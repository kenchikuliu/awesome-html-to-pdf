# Benchmarks: Markdown → PDF Utilities

Exploration to find the **fastest** and the **most feature-full** Markdown-to-PDF
tool. Each candidate converts two documents: `sample.md` (light) and
`sample-heavy.md` (heavy code blocks, many images, nested tables, definition
lists, footnotes, task lists, raw HTML + custom CSS, math, and volume).

## Methodology

* **Speed** — wall-clock time of the conversion (lower is better).
* **Feature score** — count of supported capabilities out of 10:
  `tables, code-highlight, images, custom-css, page-break, header/footer, toc, math, font-embed, raw-html`.
* **Output checks** — `pdfinfo` (page count, size) and `pdftotext` (text present).

## Top 10 candidates

| # | Tool | Engine | Install |
| - | ---- | ------ | ------- |
| 1 | [md-to-pdf](https://github.com/simonhaenisch/md-to-pdf) | Chromium | `npm i -g md-to-pdf` |
| 2 | [markdown-pdf](https://github.com/alanshaw/markdown-pdf) | Chromium | `npm i -g markdown-pdf` |
| 3 | [mdpdf](https://github.com/BlueHatbRit/mdpdf) | Chromium | `npm i -g mdpdf` |
| 4 | [grip](https://github.com/joeyespo/grip) + Chromium | GitHub render | `pip install grip` |
| 5 | [Pandoc](https://pandoc.org/) → LaTeX | TeX | `apt install pandoc texlive` |
| 6 | Pandoc → wkhtmltopdf | QtWebKit | `apt install pandoc wkhtmltopdf` |
| 7 | Pandoc → WeasyPrint | Native Py | `apt install pandoc; pip install weasyprint` |
| 8 | Pandoc → Paged.js | Chromium | `apt install pandoc; npm i -g pagedjs-cli` |
| 9 | WeasyPrint (markdown) | Native Py | `pip install markdown weasyprint` |
| 10 | marked + Chromium | Chromium | `npm i -g marked` |

## Running

```bash
cd benchmarks
./run.sh            # probe: only run tools already installed
./run.sh --install  # npm-install the Chromium-based tools first, then run
```

Results are written to `benchmarks/results.md`.

## Declared feature matrix (capability)

| Tool | tab | code | img | css | pgbrk | h/f | toc | math | font | raw | score |
| ---- | --- | ---- | --- | --- | ----- | --- | --- | ---- | ---- | ---- | ----- |
| md-to-pdf | y | y | y | y | y | y | n | n | y | y | 8 |
| markdown-pdf | y | y | y | y | y | n | n | n | y | y | 7 |
| mdpdf | y | y | y | y | y | n | n | n | y | y | 7 |
| grip+chromium | y | y | y | y | y | n | n | y | y | y | 8 |
| pandoc+latex | y | y | y | n | y | y | y | y | y | y | 9 |
| pandoc+wkhtmltopdf | y | y | y | y | y | y | y | n | y | y | 9 |
| pandoc+weasyprint | y | y | y | y | y | y | y | n | y | y | 9 |
| pandoc+pagedjs | y | y | y | y | y | y | y | y | y | y | 10 |
| weasyprint(md) | y | y | y | y | y | y | n | n | y | y | 8 |
| marked+chromium | y | y | y | y | y | y | n | n | y | y | 8 |

> Dynamic results (timing, pages, file size) for tools that actually ran are
> appended to `results.md` by `run.sh`.

## Cross-language coverage

| Language / Runtime | Tools benchmarked |
| ------------------ | ----------------- |
| JavaScript (Node)  | md-to-pdf, mdpdf, marked+chromium, pandoc→pagedjs-cli |
| Python             | grip+chromium, weasyprint(md) |
| Pandoc (Haskell CLI) | pandoc→weasyprint |

## Latest run (this machine)

<!-- LATEST-RUN-START -->
# Benchmark Results

| Sample | Tool | Ready | Time (s) | Pages | Size (KB) | Text? | Feature score |
| ------ | ---- | ----- | -------- | ----- | --------- | ----- | ------------- |
| sample | md-to-pdf | yes | 6.146677221 |           2 | 64 | yes | 8 |
| sample | mdpdf | yes | 4.787225799 |           3 | 68 | yes | 7 |
| sample | grip+chromium | yes | 6.225611570 |           2 | 60 | yes | 8 |
| sample | pandoc+weasyprint | yes | 3.278309844 |           3 | 28 | yes | 9 |
| sample | pandoc+pagedjs-cli | yes | 5.300979460 |           3 | 52 | yes | 10 |
| sample | weasyprint-md | yes | 2.434039603 |           3 | 20 | yes | 8 |
| sample | marked+chromium | yes | 7.171444293 |           3 | 64 | yes | 8 |
| sample-heavy | md-to-pdf | yes | 12.432050065 |           5 | 152 | yes | 8 |
| sample-heavy | mdpdf | yes | 6.786950705 |           5 | 148 | yes | 7 |
| sample-heavy | grip+chromium | yes | 6.899034881 |           6 | 164 | yes | 8 |
| sample-heavy | pandoc+weasyprint | yes | 4.343103289 |           7 | 64 | yes | 9 |
| sample-heavy | pandoc+pagedjs-cli | yes | 4.531955473 |           7 | 104 | yes | 10 |
| sample-heavy | weasyprint-md | yes | 2.127145479 |           6 | 36 | yes | 8 |
| sample-heavy | marked+chromium | yes | 2.993051837 |           5 | 100 | yes | 8 |

## Verdict (complex / heavy sample)

- **Fastest:** weasyprint-md (2.127145479s)
- **Most feature-full:** pandoc+pagedjs-cli (score 10/10)

## Notes

All ready tools produced a valid PDF.
- Engines not available in this environment (need apt / system libs) and excluded:
  `pandoc+latex` (TeX Live), `pandoc+wkhtmltopdf` (wkhtmltopdf), and
  `markdown-pdf` (depends on deprecated PhantomJS, non-functional).
<!-- LATEST-RUN-END -->

> Install notes: Pandoc was fetched as a static binary (`~/.local/bin/pandoc`);
> WeasyPrint/grip via `pip3 --break-system-packages`; Node tools via
> `npm i -g` with `PUPPETEER_SKIP_DOWNLOAD=true` + a `--no-sandbox` Chromium
> wrapper (`chromium-nosandbox`) exported as `PUPPETEER_EXECUTABLE_PATH`.

