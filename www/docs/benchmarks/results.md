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
