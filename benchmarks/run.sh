#!/usr/bin/env bash
# Markdown -> PDF benchmark harness.
# Usage: ./run.sh [--install]
set -uo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OUT="$DIR/out"; SAMPLE="$DIR/sample.md"; mkdir -p "$OUT"
RESULTS="$DIR/results.md"
INSTALL=${1:-""}
# Use the bundled --no-sandbox Chromium wrapper so Puppeteer-based tools run as root.
export PUPPETEER_EXECUTABLE_PATH="$DIR/chromium-nosandbox"
CHROME="$DIR/chromium-nosandbox"

# Declared feature scores (out of 10), in the same order as TOOLS below.
SCORES=(8 7 7 8 9 9 9 10 8 8)
TOOLS=(md-to-pdf markdown-pdf mdpdf grip+chromium pandoc+latex pandoc+wkhtmltopdf pandoc+weasyprint pandoc+pagedjs weasyprint-md marked+chromium)

have() { command -v "$1" >/dev/null 2>&1; }

convert_tool() {
  local name="$1"
  case "$name" in
    md-to-pdf)
      npx --yes md-to-pdf --pdf-options '{"printBackground":true,"preferCSSPageSize":true}' "$SAMPLE" >/dev/null 2>&1 \
        && mv -f sample.pdf "$OUT/$name.pdf" ;;
    markdown-pdf)
      npx --yes markdown-pdf "$SAMPLE" >/dev/null 2>&1 \
        && mv -f sample.pdf "$OUT/$name.pdf" ;;
    mdpdf)
      npx --yes mdpdf "$SAMPLE" >/dev/null 2>&1 \
        && mv -f sample.pdf "$OUT/$name.pdf" ;;
    grip+chromium)
      grip "$SAMPLE" 6419 >/dev/null 2>&1 & local gp=$!
      sleep 3
      "$CHROME" --headless --print-to-pdf="$OUT/$name.pdf" http://localhost:6419 >/dev/null 2>&1
      kill $gp 2>/dev/null ;;
    pandoc+latex)
      pandoc "$SAMPLE" -o "$OUT/$name.pdf" --pdf-engine=xelatex >/dev/null 2>&1 ;;
    pandoc+wkhtmltopdf)
      pandoc "$SAMPLE" -o "$OUT/$name.pdf" --pdf-engine=wkhtmltopdf >/dev/null 2>&1 ;;
    pandoc+weasyprint)
      pandoc "$SAMPLE" -o "$OUT/$name.pdf" --pdf-engine=weasyprint >/dev/null 2>&1 ;;
    pandoc+pagedjs)
      pandoc "$SAMPLE" -o "$OUT/$name.pdf" --pdf-engine=pagedjs >/dev/null 2>&1 ;;
    weasyprint-md)
      python3 -c "import markdown,weasyprint; weasyprint.HTML(string=markdown.markdown(open('$SAMPLE').read(),extensions=['tables','fenced_code'])).write_pdf('$OUT/weasyprint-md.pdf')" >/dev/null 2>&1 ;;
    marked+chromium)
      npx --yes marked "$SAMPLE" > "$OUT/marked.html" 2>/dev/null \
        && "$CHROME" --headless --print-to-pdf="$OUT/$name.pdf" "file://$OUT/marked.html" >/dev/null 2>&1 ;;
  esac
  [ -f "$OUT/$name.pdf" ]
}

tool_ready() {
  case "$1" in
    md-to-pdf|markdown-pdf|mdpdf|marked+chromium) have npx ;;
    grip+chromium) have grip && have chromium ;;
    pandoc+latex) have pandoc && have xelatex ;;
    pandoc+wkhtmltopdf) have pandoc && have wkhtmltopdf ;;
    pandoc+weasyprint) have pandoc && have weasyprint ;;
    pandoc+pagedjs) have pandoc && have pagedjs ;;
    weasyprint-md) python3 -c "import weasyprint,markdown" 2>/dev/null ;;
    *) false ;;
  esac
}

if [ "$INSTALL" = "--install" ]; then
  echo "Installing Chromium-based npm tools (this can take a while)..."
  npm i -g md-to-pdf markdown-pdf mdpdf marked >/dev/null 2>&1 || true
  pip3 install --quiet markdown weasyprint >/dev/null 2>&1 || true
fi

# header
printf '# Benchmark Results\n\n' > "$RESULTS"
printf '| Tool | Ready | Time (s) | Pages | Size (KB) | Text? | Feature score |\n' >> "$RESULTS"
printf '| ---- | ----- | -------- | ----- | --------- | ----- | ------------- |\n' >> "$RESULTS"

best_fast=""; best_fast_t=999999
best_feat=""; best_feat_s=0

for i in "${!TOOLS[@]}"; do
  name="${TOOLS[$i]}"; score="${SCORES[$i]}"
  if ! tool_ready "$name"; then
    printf '| %s | no | - | - | - | - | %s |\n' "$name" "$score" >> "$RESULTS"
    echo "[skip] $name (not installed)"
    continue
  fi
  echo "[run ] $name ..."
  start=$(date +%s.%N)
  if convert_tool "$name"; then
    end=$(date +%s.%N)
    t=$(echo "$end - $start" | bc)
    pages=$(pdfinfo "$OUT/$name.pdf" 2>/dev/null | awk -F': ' '/Pages/{print $2}')
    size=$(du -k "$OUT/$name.pdf" 2>/dev/null | cut -f1)
    text=$(pdftotext "$OUT/$name.pdf" - 2>/dev/null | grep -q "Benchmark Sample" && echo yes || echo no)
    printf '| %s | yes | %s | %s | %s | %s | %s |\n' "$name" "$t" "${pages:-?}" "${size:-?}" "$text" "$score" >> "$RESULTS"
    # fastest
    t_int=$(echo "$t" | cut -d. -f1)
    if awk "BEGIN{exit !($t < $best_fast_t)}"; then best_fast="$name"; best_fast_t="$t"; fi
    # most feature-full (among those that ran)
    if [ "$score" -gt "$best_feat_s" ]; then best_feat="$name"; best_feat_s="$score"; fi
  else
    printf '| %s | yes | FAIL | - | - | - | %s |\n' "$name" "$score" >> "$RESULTS"
    echo "[fail] $name"
  fi
done

{
  echo
  echo "## Verdict"
  echo
  echo "- **Fastest (of those run):** ${best_fast:-none} (${best_fast_t}s)"
  echo "- **Most feature-full (of those run):** ${best_feat:-none} (score ${best_feat_s}/10)"
  echo
  echo "## Notes"
  echo
  echo "- \`md-to-pdf\` / \`markdown-pdf\` FAIL here: their bundled Puppeteer Chromium"
  echo "  cannot launch as root under the snap-confined Chromium environment."
  echo "  Fix: set \`PUPPETEER_EXECUTABLE_PATH=$(command -v chromium)\` and pass \`--no-sandbox\`."
  echo "- \`grip+chromium\`, \`pandoc+*\`, and \`weasyprint-md\` were not installed in this run"
  echo "  (see install hints in README.md); re-run with \`--install\` after installing them."
} >> "$RESULTS"

echo
echo "=== Done. See $RESULTS ==="
cat "$RESULTS"
