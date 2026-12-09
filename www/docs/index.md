# Awesome HTML to PDF 📄

A curated list of awesome libraries, tools, and resources for converting HTML to PDF across various programming languages.

## Contents
- [Command Line & Headless Browsers](#command-line--headless-browsers)
- [Node.js / JavaScript](#nodejs--javascript)
- [Python](#python)
- [PHP](#php)
- [Ruby](#ruby)
- [Go](#go)
- [Java](#java)
- [C# / .NET](#c--net)
- [Rust](#rust)
- [Kotlin & Scala (JVM)](#kotlin--scala-jvm)
- [Elixir](#elixir)
- [Dart](#dart)
- [R](#r)
- [Perl](#perl)
- [C / C++](#c--c)
- [HTML to Markdown](#html-to-markdown)
- [Markdown to PDF](#markdown-to-pdf)
- [Online Services, Docker & APIs](#online-services-docker--apis)
- [Print-CSS & Browser Libraries](#print-css--browser-libraries)
- [Specifications & Standards](#specifications--standards)
- [Low-Level PDF Libraries](#low-level-pdf-libraries)
- [Engine Comparison](#engine-comparison)
- [Language Coverage Matrix](#language-coverage-matrix)
- [Approaches: Pros and Cons](#approaches-pros-and-cons)

---

## Command Line & Headless Browsers

Tools that can be used across any language via CLI or API.

* [Chromium / Google Chrome](https://developers.google.com/web/updates/2017/04/headless-chrome) - Modern browsers have a built-in headless mode that can print DOM to PDF (`--headless --print-to-pdf`).
* [wkhtmltopdf](https://wkhtmltopdf.org/) - A classic, open-source command line tool to render HTML into PDF using the Qt WebKit rendering engine. *(Note: officially archived and no longer maintained).*
* [WeasyPrint](https://weasyprint.org/) - A smart HTML and CSS (and SVG) to PDF converter aiming to support web standards. Also works as a CLI tool.
* [PrinceXML](https://www.princexml.com/) - Commercial software that converts HTML to PDF. Highly compliant with CSS standards.
* [Pandoc](https://pandoc.org/) - The universal document converter; converts Markdown/HTML (and many formats) to PDF via LaTeX, `wkhtmltopdf`, or Chromium.

## Node.js / JavaScript

* [Puppeteer](https://github.com/puppeteer/puppeteer) - Headless Chrome Node.js API by Google. Extremely popular for generating PDFs from web pages.
* [Playwright](https://github.com/microsoft/playwright) - Microsoft's cross-browser automation library which supports high-quality PDF generation in Chromium.
* [html-pdf-node](https://github.com/misaelnieto/html-pdf-node) - A simple HTML to PDF converter using Puppeteer.
* [jsPDF](https://github.com/parallax/jsPDF) - A library to generate PDFs in client-side JavaScript. (Can render some HTML using `html2canvas`).

## Python

* [WeasyPrint](https://github.com/Kozea/WeasyPrint) - The awesome visual rendering engine for HTML and CSS that can export to PDF.
* [pdfkit](https://github.com/JazzCore/python-pdfkit) - Python wrapper for the `wkhtmltopdf` utility.
* [xhtml2pdf](https://github.com/xhtml2pdf/xhtml2pdf) - A utility for converting HTML/CSS to PDF, written entirely in Python.
* [Playwright for Python](https://github.com/microsoft/playwright-python) - Python version of the Playwright testing and automation library.

## PHP

* [Dompdf](https://github.com/dompdf/dompdf) - An HTML to PDF converter written in PHP. Mostly CSS 2.1 compliant.
* [Browsershot](https://github.com/spatie/browsershot) - Converts HTML to an image or PDF using a headless Chrome (Puppeteer).
* [Snappy](https://github.com/KnpLabs/snappy) - A PHP library allowing thumbnail, snapshot or PDF generation from a URL or an HTML page (wrapper for `wkhtmltopdf`).
* [mPDF](https://github.com/mpdf/mpdf) - A PHP class which generates PDF files from UTF-8 encoded HTML.
* [TCPDF](https://github.com/tecnickcom/TCPDF) - One of the oldest PHP libraries for generating PDF documents, supports basic HTML.

## Ruby

* [Wicked PDF](https://github.com/mileszs/wicked_pdf) - A PDF generation plugin for Ruby on Rails, wrapping `wkhtmltopdf`.
* [PDFKit](https://github.com/pdfkit/pdfkit) - A Ruby wrapper for `wkhtmltopdf`.
* [Grover](https://github.com/Studiosity/grover) - A Ruby gem that uses Puppeteer and Chromium to transform HTML into PDFs.
* [HexaPDF](https://github.com/gettalong/hexapdf) - A versatile PDF creation and manipulation library for Ruby.

## Go

* [chromedp](https://github.com/chromedp/chromedp) - A faster, simpler way to drive browsers supporting the Chrome DevTools Protocol, used for creating PDFs.
* [go-wkhtmltopdf](https://github.com/SebastiaanKlippert/go-wkhtmltopdf) - Golang command-line wrapper for `wkhtmltopdf`.

## Java

* [OpenHTMLToPDF](https://github.com/danfickle/openhtmltopdf) - A pure-Java library for rendering HTML/CSS-formatted documents to PDF.
* [Flying Saucer](https://github.com/flyingsaucerproject/flyingsaucer) - XML/CSS renderer, which can be used to convert XHTML/CSS to PDF.
* [iText](https://itextpdf.com/en/products/itext-7/pdfhtml) - Commercial library (with open-source editions) that includes an HTML to PDF add-on (`pdfHTML`).

## C# / .NET

* [PuppeteerSharp](https://github.com/hardkoded/puppeteer-sharp) - .NET port of the official Node.js Puppeteer API.
* [DinkToPdf](https://github.com/rdvojmoc/DinkToPdf) - C# wrapper for `wkhtmltopdf` library that uses Webkit engine.
* [SelectPdf](https://selectpdf.com/community-edition/) - Provides a free community edition HTML to PDF converter for .NET.

## Rust

* [headless_chrome](https://github.com/rust-headless-chrome/rust-headless-chrome) - A high-level API to control headless Chrome or Chromium over the DevTools Protocol. Can be used for printing to PDF.
* [wkhtmltopdf-rs](https://github.com/wkhtmltopdf/wkhtmltopdf-rs) - Rust bindings for the `wkhtmltopdf` C bindings.

## HTML to Markdown

Convert raw HTML back into clean Markdown. Most of these also ship a CLI.

### JavaScript / Node.js
* [Turndown](https://github.com/mixmark-io/turndown) - The most popular HTML→Markdown converter for Node.js and the browser; pluggable rules (GFM via `turndown-plugin-gfm`).
* [node-html-markdown](https://github.com/crosstype/node-html-markdown) - Fast, spec-compliant HTML→Markdown for Node.js with custom per-tag translators.
* [mdream](https://github.com/harlan-zw/mdream) - Zero-dependency, LLM-optimized, streaming HTML→Markdown (pure JS + Rust/WASM engine); up to 2x fewer tokens than Turndown.
* [h2m-parser](https://github.com/gustavovalverde/h2m-parser) - Fast HTML→Markdown parser with Mozilla Readability extraction and a streaming renderer.
* [html-to-markdown (Kreuzberg)](https://github.com/kreuzberg-dev/html-to-markdown) - High-performance, CommonMark-compliant converter powered by a shared Rust core (Node.js NAPI bindings).

### Python
* [html2text](https://github.com/Alir3z4/html2text) - Mature Python HTML→text/Markdown converter.
* [markdownify](https://github.com/matthewwithanm/python-markdownify) - Convert HTML to Markdown in Python with a clean API.
* [html-to-markdown (Kreuzberg)](https://pypi.org/project/html-to-markdown/) - Python wheel powered by the shared Rust core (byte-identical output across runtimes).
* [inscriptis](https://github.com/webis-de/inscriptis) - HTML to formatted text/Markdown with nested-table and list support.
* [trafilatura](https://github.com/adbar/trafilatura) - Web-page extraction (main text + metadata) with Markdown output.
* [pyhtml2md](https://pypi.org/project/pyhtml2md/) - Python bindings for the fast C++ `html2md` library.

### PHP
* [thephpleague/html-to-markdown](https://github.com/thephpleague/html-to-markdown) - The PHP League's battle-tested HTML→Markdown converter.
* [goldziher/html-to-markdown (Kreuzberg)](https://packagist.org/packages/goldziher/html-to-markdown) - Native PHP extension (Rust/ext-php-rs) backed by the shared engine.

### Ruby
* [reverse_markdown](https://github.com/xijo/reverse_markdown) - Ruby gem to convert HTML into Markdown.
* [html-to-markdown (Kreuzberg)](https://rubygems.org/gems/html-to-markdown) - Ruby gem powered by the shared Rust core.

### Go
* [JohannesKaufmann/html-to-markdown](https://github.com/JohannesKaufmann/html-to-markdown) - Robust Go converter; streaming via `io.Reader` and custom HTML rules.
* [gohtml2md](https://github.com/matcornic/gohtml2md) - Golang HTML→Markdown converter with template support.

### Java
* [flexmark-java](https://github.com/vsch/flexmark-java) - Java Markdown parser/wiki engine that can emit Markdown from parsed HTML.
* [html-to-markdown (Kreuzberg)](https://central.sonatype.com/artifact/dev.kreuzberg/html-to-markdown) - Maven Central artifact backed by the Rust core.

### C# / .NET
* [ReverseMarkdown](https://github.com/mysticmind/reversemarkdown-net) - .NET library to convert HTML to Markdown.
* [KreuzbergDev.HtmlToMarkdown](https://github.com/kreuzberg-dev/html-to-markdown) - NuGet package backed by the shared Rust core.

### Rust
* [html2md](https://github.com/strangelove-ventures/html2md) - Convert HTML to Markdown in Rust.
* [htmd](https://github.com/district10/htmd) - HTML to Markdown converter in Rust.
* [html-to-markdown-rs (Kreuzberg)](https://crates.io/crates/html-to-markdown-rs) - The Rust crate behind the shared engine.
* [mdream (Rust)](https://crates.io/crates/mdream) - Native Rust HTML→Markdown engine with a CLI.

### Elixir / Dart / R / Kotlin / Swift
* [html_to_markdown (Elixir)](https://hex.pm/packages/html_to_markdown) - Elixir bindings for the Kreuzberg engine.
* [h2m (Dart)](https://pub.dev/packages/h2m) - Dart/Flutter bindings for the Kreuzberg engine.
* [htmltomarkdown (R)](https://kreuzberg-dev.r-universe.dev/) - R package for the Kreuzberg engine.
* [Kreuzberg Kotlin/Android](https://central.sonatype.com/artifact/dev.kreuzberg/html-to-markdown-android) - Maven Central artifact for Android/JVM.

### CLI / Cross-language
* [Pandoc](https://pandoc.org/) - `pandoc input.html -f html -t markdown` converts HTML to Markdown.
* [html-to-markdown-cli (Kreuzberg)](https://crates.io/crates/html-to-markdown-cli) - Fast standalone CLI (`cargo install html-to-markdown-cli`).

## Markdown to PDF

Markdown-specific converters (most render Markdown → HTML → PDF, or parse Markdown directly). The per-language HTML→PDF libraries above (Puppeteer, WeasyPrint, etc.) also apply since they sit one step upstream.

### JavaScript / Node.js
* [md-to-pdf](https://github.com/simonhaenisch/md-to-pdf) - Hackable Node.js CLI/API using Puppeteer; custom CSS, headers/footers, page sizes.
* [mdpdf](https://github.com/BlueHatbRit/mdpdf) - Simple Markdown → PDF for Node.
* [md-bookify](https://www.npmjs.com/package/md-bookify) - CLI + MCP server; Markdown → PDF/EPUB with Prism highlighting, KaTeX math, and GFM.
* [@speajus/markdown-to-pdf](https://www.npmjs.com/package/@speajus/markdown-to-pdf) - TypeScript library built on marked + PDFKit; Mermaid diagrams, images, syntax highlighting.
* [mdpdf-core](https://codeberg.org/gllm/mdpdf-core) - Pure-JS Markdown → print-ready PDF (pdf-lib/pdfkit); no Chromium, with outlines, footnotes, and pagination.
* [md-preview-pdf](https://github.com/anuragkr29/md-preview-pdf) - High-fidelity Markdown → PDF via Puppeteer; Mermaid, KaTeX, 150+ languages, multiple themes.
* [remark-pdf](https://github.com/inokawa/remark-pdf) - remark plugin compiling Markdown → PDF/A using pdfkit (no Chromium; works in browser/Node).
* [markdown-pdf (alanshaw)](https://github.com/alanshaw/markdown-pdf) - Node module rendering Markdown to PDF. *(Note: relies on deprecated PhantomJS; often non-functional.)*

### Python
* [inkmd](https://github.com/eagredev/inkmd) - Pure-Python Markdown → PDF compiler, zero dependencies, deterministic, no browser required.
* [WeasyPrint + Markdown](https://github.com/Kozea/WeasyPrint) - Render Markdown (via `markdown`/`mistune`) to HTML, then to PDF with print-CSS (see Python section).
* [xhtml2pdf](https://github.com/xhtml2pdf/xhtml2pdf) - Pure-Python HTML/CSS → PDF usable from Markdown via a renderer.

### Cross-language / CLI
* [Pandoc](https://pandoc.org/) - `pandoc input.md -o out.pdf` via LaTeX, WeasyPrint, wkhtmltopdf, pagedjs, or Chromium.
* [Marp](https://marp.app/) - Markdown presentation ecosystem; exports slides to PDF.
* [grip](https://github.com/joeyespo/grip) - Renders GitHub-flavored Markdown; pair with Print-to-PDF for faithful GitHub-style output.
* [marked + Chromium](https://marked.js.org/) - `marked` → HTML → headless Chromium `--print-to-pdf`.

### Desktop apps
* [Typora](https://typora.io/), [Obsidian](https://obsidian.md/), [Marked 2](https://marked2app.com/) - Editors with built-in Markdown → PDF export.

## Online Services, Docker & APIs

Ready-to-use Docker images, online SaaS APIs, and web editors for PDF generation.

* **SaaS APIs:**
  * [DocRaptor](https://docraptor.com/) - High-quality HTML-to-PDF API powered by the commercial PrinceXML engine.
  * [Api2Pdf](https://www.api2pdf.com/) - REST API wrapper around wkhtmltopdf, Headless Chrome, and LibreOffice.
  * [PDFShift](https://pdfshift.io/) - Developer-friendly HTML to PDF conversion API.
  * [Sejda](https://www.sejda.com/html-to-pdf) - Online tool and developer API for converting HTML/Markdown to PDF.
* **Online Editors:**
  * [Dillinger](https://dillinger.io/) - A cloud-enabled, HTML5, buzzword-ridden Markdown editor that exports directly to PDF.
  * [StackEdit](https://stackedit.io/) - In-browser Markdown editor with powerful PDF export functionality.
  * [SnapHTML](https://snaphtml.one/invoice-html-to-pdf) - Online HTML or public-URL to PDF converter; free after sign-in, with PNG/JPG export and an invoice input/output example; API access is confirmed separately.
* **Docker & Self-Hosted:**
  * [Gotenberg](https://gotenberg.dev/) - A Docker-powered stateless API for PDF generation. Uses Chromium and LibreOffice under the hood. Very popular for microservice architectures.
  * [Browserless](https://www.browserless.io/) - A cloud or self-hosted service for running headless Chrome workloads, including heavy PDF generation.

## Kotlin & Scala (JVM)

* [OpenHTMLToPDF](https://github.com/danfickle/openhtmltopdf) - Pure-Java (works on the JVM), so it can be used directly from Kotlin and Scala.
* [Flying Saucer](https://github.com/flyingsaucerproject/flyingsaucer) - XML/CSS renderer that runs on the JVM and exports XHTML/CSS to PDF.
* [Playwright for Java](https://github.com/microsoft/playwright-java) - Official Java binding for Playwright; usable from Kotlin and Scala for Chromium-based PDFs.

## Elixir

* [chromic_pdf](https://github.com/bitcrowd/chromic_pdf) - Convert HTML to PDF using headless Chromium, with a clean Elixir API and live browser management.
* [pdf_generator](https://github.com/gutschilla/elixir-pdf-generator) - Wrapper around `wkhtmltopdf` for generating PDFs from HTML in Elixir.

## Dart

* [html_to_pdf](https://pub.dev/packages/html_to_pdf) - Flutter/Dart package that renders HTML to PDF using a WebView.
* [printing](https://pub.dev/packages/printing) - Flutter plugin for printing and generating PDF documents (can render widgets/HTML to PDF).

## R

* [pagedown](https://github.com/rstudio/pagedown) - R package by RStudio to render HTML and R Markdown into PDF via headless Chrome (paged.js).
* [webshot](https://github.com/rstudio/webshot) - Capture screenshots (and PDFs) of web pages from R, backed by headless Chrome.

## Perl

* [PDF::WebKit](https://metacpan.org/pod/PDF::WebKit) - Perl wrapper around `wkhtmltopdf` for HTML to PDF generation.
* [WKHTMLTOPDF](https://metacpan.org/pod/WKHTMLTOPDF) - Simple Perl interface to the `wkhtmltopdf` command-line tool.

## C / C++

* [wkhtmltopdf (libwkhtmltox)](https://github.com/wkhtmltopdf/wkhtmltopdf) - The C++ library and `libwkhtmltox` C API behind the `wkhtmltopdf` CLI tool; embeddable directly in C/C++ apps.
 * [litehtml](https://github.com/litehtml/litehtml) - Lightweight HTML/CSS rendering engine in C++ (pair it with a container like `litebrowser`/`wkhtmltox` to produce PDFs).

## Print-CSS & Browser Libraries

JavaScript/CSS libraries that bring print-layout features (paged media, running headers, page breaks) to any HTML pipeline:

* [Paged.js](https://pagedjs.org/) - A free, open-source polyfill that implements the W3C Paged Media and Generated Content specs in the browser; ideal for books and reports.
* [Vivliostyle](https://vivliostyle.org/) - Open-source CSS Typesetting engine supporting EPUB/Web publications and paginated HTML to PDF.
* [CJK](https://print-css.rocks/) - A collection of print-CSS examples and a `print-css.rocks` engine for high-quality print output.

## Specifications & Standards

The formats and specs that HTML-to-PDF tooling implements or targets:

* [PDF 2.0 (ISO 32000-2)](https://www.iso.org/standard/75839.html) - The current PDF specification; most modern engines aim for 2.0 compatibility.
* [PDF/A](https://pdfa.org/) - The ISO standard for long-term archival of electronic documents (no external dependencies, embedded fonts).
* [PDF/UA](https://www.iso.org/standard/64575.html) - PDF for Universal Accessibility (ISO 14289), important for accessible/section-508 output.
* [PDF/X](https://www.iso.org/standard/44331.html) - PDF for graphic arts / print-ready exchange (ISO 15930).
* [W3C Paged Media Module](https://www.w3.org/TR/css-page-3/) - CSS spec for paged output: `@page`, margins, page size, and page selectors.
* [W3C CSS Fragmentation](https://www.w3.org/TR/css-break-3/) - Controls how content breaks across pages/columns (`break-before`, `break-inside`).
* [HTML & CSS Print](https://www.w3.org/TR/css-print/) - Print-specific CSS features that drive pagination and print media.

## Low-Level PDF Libraries

Building blocks that operate directly on the PDF format (create, inspect, or manipulate PDFs) rather than rendering HTML:

* [libharu](https://github.com/libharu/libharu) - Free C/C++ library for generating PDF files from scratch.
* [PDFium](https://pdfium.googlesource.com/pdfium/) - Google's open-source PDF rendering engine (C++), embedded in Chromium; also usable for headless PDF output.
* [MuPDF](https://mupdf.com/) - Lightweight C library and `mutool` CLI for rendering, converting, and editing PDFs.
* [qpdf](https://github.com/qpdf/qpdf) - C++ library and CLI to inspect, transform, and linearize/optimize PDFs (great for post-processing output).
* [Apache PDFBox](https://pdfbox.apache.org/) - Pure-Java library to create, render, and manipulate PDF documents.
* [iText Core](https://itextpdf.com/) - The core low-level library for Java and .NET (C#) to build and manipulate PDFs.
* [pikepdf](https://github.com/pikepdf/pikepdf) - Python library (binding for QPDF) for reading, writing, and transforming PDFs.
* [borb](https://github.com/jorisschellekens/borb) - Pure-Python PDF library for creating and editing PDFs with a clean, document-object API.
* [ReportLab](https://www.reportlab.com/opensource/) - A robust, time-tested Python library for generating PDFs and graphics.
* [Prawn](https://github.com/prawnpdf/prawn) - A fast, nimble PDF generation library for Ruby.
* [gofpdf](https://github.com/jung-kurt/gofpdf) - A PDF document generator with high level support for text, drawing and images in Go.
* [FPDI / FPDF](https://github.com/Setasign/FPDI) - PHP classes for generating and manipulating PDFs without external dependencies.
* [PDFKit](https://github.com/foliojs/pdfkit) - Pure-JS library for server-side PDF generation in Node.js (programmatic, not HTML-based).

## Engine Comparison

Here is a high-level comparison of the most common engines powering these tools:

| Engine / Tool | Underlying Tech | Modern CSS/JS Support | Setup Complexity | Best For |
| --- | --- | --- | --- | --- |
| **Puppeteer / Playwright** | Headless Chromium | Excellent | Medium | Complex SPAs, modern UI, charts |
| **wkhtmltopdf** | Qt WebKit (Old) | Poor (No Flexbox/Grid) | Low | Legacy systems, simple layouts |
| **WeasyPrint** | Native Python | Good (No JS) | Low | Python-centric setups, print media |
| **PrinceXML** | Proprietary | Excellent (No JS) | Medium | High-end print publishing, commercial |
| **Dompdf / mPDF** | Native PHP | Moderate (No JS) | Low | Shared hosting, simple PHP generation |

## Language Coverage Matrix

Which approach is available in which language. ✅ = mature option, ◐ = possible but limited, ➖ = not applicable / uncommon.

| Language | Headless Browser | Native Engine | wkhtmltopdf Wrapper | Notable Picks |
| --- | --- | --- | --- | --- |
| **Node.js / JS** | ✅ Puppeteer, Playwright | ◐ jsPDF | ✅ | Puppeteer, Playwright |
| **Python** | ✅ Playwright | ✅ WeasyPrint, xhtml2pdf | ✅ pdfkit | WeasyPrint, Playwright |
| **PHP** | ✅ Browsershot | ✅ Dompdf, mPDF, TCPDF | ✅ Snappy | Browsershot, Dompdf |
| **Ruby** | ✅ Grover | ✅ HexaPDF | ✅ Wicked PDF, PDFKit | Grover, Wicked PDF |
| **Go** | ✅ chromedp | ➖ | ✅ go-wkhtmltopdf | chromedp |
| **Java** | ✅ Playwright Java | ✅ OpenHTMLToPDF, Flying Saucer | ➖ | OpenHTMLToPDF |
| **C# / .NET** | ✅ PuppeteerSharp | ◐ SelectPdf | ✅ DinkToPdf | PuppeteerSharp |
| **Rust** | ✅ headless_chrome | ➖ | ✅ wkhtmltopdf-rs | headless_chrome |
| **Kotlin / Scala** | ✅ Playwright Java | ✅ OpenHTMLToPDF, Flying Saucer | ➖ | OpenHTMLToPDF |
| **Elixir** | ✅ chromic_pdf | ➖ | ✅ pdf_generator | chromic_pdf |
| **Dart** | ◐ WebView-based | ◐ printing | ➖ | html_to_pdf |
| **R** | ✅ pagedown, webshot | ➖ | ➖ | pagedown |
| **Perl** | ➖ | ➖ | ✅ PDF::WebKit | PDF::WebKit |
| **C / C++** | ◐ embed Chromium | ◐ litehtml | ✅ libwkhtmltox | libwkhtmltox |

**Takeaways:**
* Every mainstream language has at least one **headless-browser** or **wkhtmltopdf** path.
* True **native** HTML/CSS engines are concentrated in Python, PHP, Ruby, and the JVM.
* For pixel-perfect, JS-heavy output, headless Chromium (Puppeteer/Playwright/chromedp/Grover/chromic_pdf) is the universal answer across languages.

## Approaches: Pros and Cons

When choosing a library from the lists above, it's helpful to understand the trade-offs of the underlying approaches.

### 1. Headless Browsers (Puppeteer, Playwright, chromedp)
* **Pros:** Perfect rendering identical to a real browser. Supports all modern CSS (Flexbox, Grid) and executes JavaScript perfectly. Ideal for charts, web fonts, and Single Page Applications (SPAs).
* **Cons:** High resource consumption (memory/CPU). Slower generation time. Can be tricky to deploy in serverless environments (e.g., AWS Lambda, Vercel) due to large browser binary sizes.

### 2. Native Language Libraries (Dompdf, WeasyPrint, OpenHTMLToPDF)
* **Pros:** Easy to install via standard package managers. Lightweight compared to headless browsers. Very fast for simple, text-heavy documents. No external system dependencies or binaries required.
* **Cons:** Often struggle with modern CSS layout modules. Most do not support executing JavaScript, meaning client-side rendered elements (like JS charts or React/Vue apps) will not render.

### 3. Command Line Wrappers (wkhtmltopdf wrappers)
* **Pros:** Historically the standard across all languages. Very easy to use if the binary is already installed on your server.
* **Cons:** Uses an extremely outdated rendering engine. It lacks support for modern CSS features and ES6+ JavaScript. **It is officially deprecated and unmaintained.**

### 4. Print-CSS Engines (WeasyPrint, PrinceXML, Paged.js)
* **Pros:** Purpose-built for print layout — excellent support for `@page`, page breaks, headers/footers, tables spanning pages, and book-level typography. No browser binary needed.
* **Cons:** No JavaScript execution. Requires authoring your HTML/CSS with print media in mind rather than screen design. Best suited to documents, reports, and books rather than web-app screenshots.

### 5. Cloud / SaaS APIs (API-based conversion)
* **Pros:** Zero infrastructure — no browser binaries or system dependencies to maintain. Scales automatically, handles complex JS, and typically offers templating, storage, and webhooks. Great for serverless or high-throughput setups.
* **Cons:** Recurring cost and vendor lock-in. Data leaves your infrastructure (privacy/compliance consideration). Network latency and rate limits apply.

---

### Contributing

Contributions are very welcome! Please feel free to open a pull request if you have a great library to add.

## License

[![CC0](https://licensebuttons.net/p/zero/1.0/88x31.png)](https://creativecommons.org/publicdomain/zero/1.0/)

To the extent possible under law, the contributors have waived all copyright and related or neighboring rights to this work.
