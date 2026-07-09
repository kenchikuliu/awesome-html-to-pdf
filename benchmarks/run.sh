#!/usr/bin/env bash
# Markdown -> PDF benchmark harness (benchmarks both a light and a heavy sample).
# Usage: ./run.sh [--install]
set -uo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OUT="$DIR/out"; SAMPLE_DIR="$DIR"; mkdir -p "$OUT"
RESULTS="$DIR/results.md"
INSTALL=${1:-""}
# Use the bundled --no-sandbox Chromium wrapper so Puppeteer-based tools run as root.
export PUPPETEER_EXECUTABLE_PATH="$DIR/chromium-nosandbox"
CHROME="$DIR/chromium-nosandbox"
# Ensure user-installed binaries (pandoc, weasyprint, grip, pagedjs, chrome) are found.
export PATH="$HOME/.local/bin:$PATH"

# Declared feature scores (out of 10), in the same order as TOOLS below.
SCORES=(8 7 8 9 10 8 8)
TOOLS=(md-to-pdf mdpdf grip+chromium pandoc+weasyprint pandoc+pagedjs-cli weasyprint-md marked+chromium)
SAMPLES=(sample.md sample-heavy.md)

have() { command -v "$1" >/dev/null 2>&1; }

convert_tool() {
  local name="$1" samp="$2"
  local base out; base=$(basename "$samp" .md); out="$OUT/$name-$base.pdf"
  case "$name" in
    md-to-pdf)
      npx --yes md-to-pdf --pdf-options '{"printBackground":true,"preferCSSPageSize":true}' "$samp" >/dev/null 2>&1 \
        && mv -f "$base.pdf" "$out" ;;
    mdpdf)
      npx --yes mdpdf "$samp" >/dev/null 2>&1 \
        && mv -f "$base.pdf" "$out" ;;
    grip+chromium)
      grip "$samp" 6419 >/dev/null 2>&1 & local gp=$!
      sleep 3
      "$CHROME" --headless --print-to-pdf="$out" http://localhost:6419 >/dev/null 2>&1
      kill $gp 2>/dev/null ;;
    pandoc+weasyprint)
      pandoc "$samp" -o "$out" --pdf-engine=weasyprint >/dev/null 2>&1 ;;
    pandoc+pagedjs-cli)
      pandoc "$samp" -o "$out" --pdf-engine=pagedjs-cli >/dev/null 2>&1 ;;
    weasyprint-md)
      python3 -c "import markdown,weasyprint; weasyprint.HTML(string=markdown.markdown(open('$samp').read(),extensions=['tables','fenced_code'])).write_pdf('$out')" >/dev/null 2>&1 ;;
    marked+chromium)
      npx --yes marked "$samp" > "$OUT/marked-$base.html" 2>/dev/null \
        && "$CHROME" --headless --print-to-pdf="$out" "file://$OUT/marked-$base.html" >/dev/null 2>&1 ;;
  esac
  [ -f "$out" ]
}

tool_ready() {
  case "$1" in
    md-to-pdf|mdpdf|marked+chromium) have npx ;;
    grip+chromium) have grip && have chromium ;;
    pandoc+weasyprint) have pandoc && have weasyprint ;;
    pandoc+pagedjs-cli) have pandoc && have pagedjs-cli ;;
    weasyprint-md) python3 -c "import weasyprint,markdown" 2>/dev/null ;;
    *) false ;;
  esac
}

if [ "$INSTALL" = "--install" ]; then
  echo "Installing Chromium-based npm tools (this can take a while)..."
  npm i -g md-to-pdf mdpdf marked >/dev/null 2>&1 || true
  pip3 install --quiet markdown weasyprint >/dev/null 2>&1 || true
fi

# header
printf '# Benchmark Results\n\n' > "$RESULTS"
printf '| Sample | Tool | Ready | Time (s) | Pages | Size (KB) | Text? | Feature score |\n' >> "$RESULTS"
printf '| ------ | ---- | ----- | -------- | ----- | --------- | ----- | ------------- |\n' >> "$RESULTS"

best_fast=""; best_fast_t=999999
best_feat=""; best_feat_s=0
FAILS=""

for samp in "${SAMPLES[@]}"; do
  base=$(basename "$samp" .md)
  for i in "${!TOOLS[@]}"; do
    name="${TOOLS[$i]}"; score="${SCORES[$i]}"
    if ! tool_ready "$name"; then
      printf '| %s | %s | no | - | - | - | - | %s |\n' "$base" "$name" "$score" >> "$RESULTS"
      echo "[skip] $name (not installed)"
      continue
    fi
    echo "[run ] $name <- $base"
    start=$(date +%s.%N)
    if convert_tool "$name" "$samp"; then
      end=$(date +%s.%N)
      t=$(echo "$end - $start" | bc)
      out="$OUT/$name-$base.pdf"
      pages=$(pdfinfo "$out" 2>/dev/null | awk -F': ' '/Pages/{print $2}')
      size=$(du -k "$out" 2>/dev/null | cut -f1)
      pdftotext "$out" - 2>/dev/null > /tmp/bench_txt.txt
      if grep -qi "Benchmark" /tmp/bench_txt.txt; then text=yes; else text=no; fi
      printf '| %s | %s | yes | %s | %s | %s | %s | %s |\n' "$base" "$name" "$t" "${pages:-?}" "${size:-?}" "$text" "$score" >> "$RESULTS"
      # Verdict uses the heavy sample as the representative "complex" document.
      if [ "$base" = "sample-heavy" ]; then
        if awk "BEGIN{exit !($t < $best_fast_t)}"; then best_fast="$name"; best_fast_t="$t"; fi
        if [ "$score" -gt "$best_feat_s" ]; then best_feat="$name"; best_feat_s="$score"; fi
      fi
    else
      printf '| %s | %s | yes | FAIL | - | - | - | %s |\n' "$base" "$name" "$score" >> "$RESULTS"
      FAILS="${FAILS}- \`$name\` ran but produced no PDF (engine/launch issue).\n"
      echo "[fail] $name"
    fi
  done
done

{
  echo
  echo "## Verdict (complex / heavy sample)"
  echo
  echo "- **Fastest:** ${best_fast:-none} (${best_fast_t}s)"
  echo "- **Most feature-full:** ${best_feat:-none} (score ${best_feat_s}/10)"
  echo
  echo "## Notes"
  echo
  if [ -z "$FAILS" ]; then
    echo "All ready tools produced a valid PDF."
  else
    printf "%b" "$FAILS"
  fi
  echo "- Engines not available in this environment (need apt / system libs) and excluded:"
  echo "  \`pandoc+latex\` (TeX Live), \`pandoc+wkhtmltopdf\` (wkhtmltopdf), and"
  echo "  \`markdown-pdf\` (depends on deprecated PhantomJS, non-functional)."
} >> "$RESULTS"

# Inject the freshly generated results into the benchmark README (between markers).
python3 - "$RESULTS" "$DIR/README.md" <<'PY'
import sys
res, readme = sys.argv[1], sys.argv[2]
content = open(res).read().strip()
text = open(readme).read()
start, end = "<!-- LATEST-RUN-START -->", "<!-- LATEST-RUN-END -->"
pre, post = text.split(start)[0], text.split(end)[1]
open(readme, "w").write(pre + start + "\n" + content + "\n" + end + post)
PY

echo
echo "=== Done. See $RESULTS ==="
cat "$RESULTS"
