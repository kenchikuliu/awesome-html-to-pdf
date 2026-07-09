# Markdown-to-PDF Benchmark Candidates

This document outlines the top 10 Markdown-to-PDF tools to evaluate for the `./benchmarks` exploration. The goal of these benchmarks is to determine which tool is the **fastest** (lowest generation time, lowest memory footprint) and which is the **most feature-full** (best support for advanced CSS, headers, footers, Table of Contents, and custom page sizes).

## 1. Pandoc
* **Engine**: Universal converter (Markdown -> LaTeX/Chromium/wkhtmltopdf -> PDF)
* **Speed**: Slow to Medium (depends heavily on the chosen `--pdf-engine`). LaTeX is slow but perfect; Chromium is faster.
* **Features**: Extremely feature-full. Supports citations, footnotes, math, and cross-references.
* **Benchmark Focus**: Test against different engines (`--pdf-engine=pdflatex` vs `--pdf-engine=weasyprint`).

## 2. md-to-pdf
* **Engine**: Node.js + Puppeteer (Headless Chromium)
* **Speed**: Medium (Chromium overhead).
* **Features**: Very high. Supports custom CSS, front-matter configuration, headers, footers, and code highlighting.
* **Benchmark Focus**: Best modern CSS/JS support vs. Chromium launch overhead.

## 3. markdown-pdf
* **Engine**: Node.js + Headless Browser (historically PhantomJS, now Puppeteer-backed alternatives)
* **Speed**: Medium to Fast.
* **Features**: Basic. Simple pipeline that converts MD to HTML and prints. Good for quick, simple documents.
* **Benchmark Focus**: Pure execution speed for simple text documents.

## 4. Marp CLI
* **Engine**: Node.js + Headless Chromium
* **Speed**: Medium.
* **Features**: Specialized. The absolute best tool for converting Markdown into **presentations/slides** in PDF format. Includes its own directives for pagination.
* **Benchmark Focus**: Feature test for slide-deck style PDFs and page-breaking logic.

## 5. mdpdf
* **Engine**: Node.js + Puppeteer
* **Speed**: Medium.
* **Features**: Focuses on GitHub-flavored markdown and local stylesheet injection. Very clean output.
* **Benchmark Focus**: Output aesthetics (GitHub style) vs execution speed.

## 6. Gotenberg (API)
* **Engine**: Docker / Go + Chromium / LibreOffice
* **Speed**: Fast at scale (stateless, warm containers), but has network/API overhead for a single file.
* **Features**: High. Send a Markdown file (and accompanying CSS/images) via a `curl` request and get a PDF back.
* **Benchmark Focus**: Throughput/Concurrency (how many PDFs it can generate per second).

## 7. WeasyPrint (via python-markdown)
* **Engine**: Native Python Print-CSS engine.
* **Speed**: Fast for text, but can be slow for massive tables.
* **Features**: Best-in-class for true print-media CSS (`@page` rules, margins, CSS-driven page numbers). Does not support JS.
* **Benchmark Focus**: Pagination perfection and lack of Chromium overhead.

## 8. Grip
* **Engine**: Python (renders via GitHub API or locally) -> Browser Print
* **Speed**: Slow (often relies on network or manual browser printing).
* **Features**: Pixel-perfect replication of GitHub's markdown styling, including issue linking and syntax highlighting.
* **Benchmark Focus**: Visual fidelity for developer-centric documentation.

## 9. R pagedown
* **Engine**: R + paged.js + headless Chromium
* **Speed**: Medium.
* **Features**: Incredible for data-heavy documents, academic papers, and dynamic reports. Uses `paged.js` to polyfill print-CSS features in Chromium.
* **Benchmark Focus**: Handling of complex mathematical formatting and heavy datasets.

## 10. Raw Pipeline (cmark + wkhtmltopdf)
* **Engine**: C (`cmark`) piped directly to C++ (`wkhtmltopdf`).
* **Speed**: **Lightning Fast.**
* **Features**: Low. You must supply your own CSS, and modern CSS features (Flexbox/Grid) will fail.
* **Benchmark Focus**: Establishing the absolute baseline for maximum speed.

---

### Recommended Benchmark Methodology
To accurately evaluate these, the `./benchmarks` suite should include:
1. **The "Simple" Test**: A 1-page markdown file with basic text and lists. (Tests startup latency).
2. **The "Heavy" Test**: A 100-page markdown file with massive tables and base64 encoded images. (Tests memory consumption and engine efficiency).
3. **The "Feature" Test**: A markdown file containing Mermaid.js diagrams, MathJax/LaTeX equations, front-matter, and syntax-highlighted code blocks. (Tests capability).
