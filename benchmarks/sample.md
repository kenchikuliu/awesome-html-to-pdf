<!--
Markdown → PDF benchmark sample.
Exercises: headings, TOC, tables, fenced code, images (inline SVG, offline),
custom CSS, a manual page break, raw HTML, and math (where supported).
-->
# Benchmark Sample Document

## Table of Contents

- [Heading One](#heading-one)
- [Heading Two](#heading-two)
- [A Table](#a-table)
- [Code Block](#code-block)
- [An Image](#an-image)
- [Custom CSS](#custom-css)
- [Math](#math)

## Heading One

Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor
incididunt ut labore et dolore magna aliqua.

## Heading Two

Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris.

## A Table

| Feature     | Supported | Notes              |
| ----------- | :-------: | ------------------ |
| Tables      |    yes    | GitHub flavored    |
| Code        |    yes    | Syntax highlighted |
| Page break  |    yes    | See below          |

## Code Block

```js
function greet(name) {
  // a comment to test highlighting
  return `Hello, ${name}!`;
}
console.log(greet("PDF"));
```

## An Image

![inline svg](data:image/svg+xml;utf8,<svg xmlns="http://www.w3.org/2000/svg" width="120" height="60"><rect width="120" height="60" fill="%23cde"/><text x="10" y="35" font-size="16">SVG</text></svg>)

## Custom CSS

<div style="color:#b00;font-weight:bold">This text should be red and bold.</div>

## Page Break

<div style="page-break-before:always"></div>

## Math

Inline math: $E = mc^2$. Display math:

$$
\int_0^\infty e^{-x^2}\,dx = \frac{\sqrt{\pi}}{2}
$$

## Raw HTML

<blockquote>Raw HTML blockquote to test passthrough.</blockquote>

End of sample.
