# Benchmark Results

| Tool | Ready | Time (s) | Pages | Size (KB) | Text? | Feature score |
| ---- | ----- | -------- | ----- | --------- | ----- | ------------- |
| md-to-pdf | yes | FAIL | - | - | - | 8 |
| markdown-pdf | yes | FAIL | - | - | - | 7 |
| mdpdf | yes | 5.034141492 |           3 | 68 | yes | 7 |
| grip+chromium | no | - | - | - | - | 8 |
| pandoc+latex | no | - | - | - | - | 9 |
| pandoc+wkhtmltopdf | no | - | - | - | - | 9 |
| pandoc+weasyprint | no | - | - | - | - | 9 |
| pandoc+pagedjs | no | - | - | - | - | 10 |
| weasyprint-md | no | - | - | - | - | 8 |
| marked+chromium | yes | 2.796605086 |           3 | 64 | yes | 8 |

## Verdict

- **Fastest (of those run):** marked+chromium (2.796605086s)
- **Most feature-full (of those run):** marked+chromium (score 8/10)

## Notes

- `md-to-pdf` / `markdown-pdf` FAIL here: their bundled Puppeteer Chromium
  cannot launch as root under the snap-confined Chromium environment.
  Fix: set `PUPPETEER_EXECUTABLE_PATH=/snap/bin/chromium` and pass `--no-sandbox`.
- `grip+chromium`, `pandoc+*`, and `weasyprint-md` were not installed in this run
  (see install hints in README.md); re-run with `--install` after installing them.
