<!--
Heavy Markdown -> PDF stress sample.
Exercises: many languages / long code blocks, multiple images, nested tables,
definition lists, footnotes, task lists, raw HTML + custom CSS (columns, boxes,
watermark), math, page breaks, and large volume to test performance.
-->
# Heavy Benchmark Sample

## Contents

1. [Code blocks](#code-blocks)
2. [Images](#images)
3. [Complex formatting](#complex-formatting)
4. [Math](#math)
5. [Volume](#volume)

## Code blocks

### Python

```python
from dataclasses import dataclass
from typing import Iterator

@dataclass
class Node:
    value: int
    left: "Node | None" = None
    right: "Node | None" = None

    def inorder(self) -> Iterator[int]:
        if self.left:
            yield from self.left.inorder()
        yield self.value
        if self.right:
            yield from self.right.inorder()

def build(items: list[int]) -> Node | None:
    """Build a minimal BST from a sorted list (O(n) with this trick)."""
    if not items:
        return None
    mid = len(items) // 2
    root = Node(items[mid])
    root.left = build(items[:mid])
    root.right = build(items[mid + 1:])
    return root

if __name__ == "__main__":
    tree = build([1, 2, 3, 4, 5, 6, 7])
    assert list(tree.inorder()) == [1, 2, 3, 4, 5, 6, 7]
```

### Rust

```rust
use std::collections::HashMap;

fn word_count(text: &str) -> HashMap<&str, usize> {
    let mut counts = HashMap::new();
    for word in text.split_whitespace() {
        *counts.entry(word).or_insert(0) += 1;
    }
    counts
}

fn main() {
    let map = word_count("the quick brown fox the lazy dog");
    println!("the = {}", map.get("the").unwrap_or(&0));
}
```

### Go

```go
package main

import (
	"fmt"
	"sync"
)

func main() {
	var wg sync.WaitGroup
	ch := make(chan int, 10)
	for i := 0; i < 5; i++ {
		wg.Add(1)
		go func(n int) {
			defer wg.Done()
			ch <- n * n
		}(i)
	}
	wg.Wait()
	close(ch)
	for v := range ch {
		fmt.Println(v)
	}
}
```

### SQL

```sql
WITH ranked AS (
  SELECT user_id, amount,
         RANK() OVER (PARTITION BY user_id ORDER BY amount DESC) AS rk
  FROM transactions
  WHERE created_at >= now() - interval '30 days'
)
SELECT user_id, amount
FROM ranked
WHERE rk = 1
ORDER BY amount DESC
LIMIT 100;
```

### Bash

```bash
#!/usr/bin/env bash
set -euo pipefail
for f in *.md; do
  words=$(wc -w < "$f")
  echo "$f: $words words"
done
```

### JSON & YAML

```json
{
  "name": "awesome-html-to-pdf",
  "engines": ["chromium", "weasyprint", "wkhtmltopdf"],
  "nested": { "a": { "b": { "c": [1, 2, 3] } } }
}
```

```yaml
services:
  converter:
    image: ghcr.io/example/converter:latest
    environment:
      ENGINE: chromium
    ports: ["8000:8000"]
```

## Images

Inline SVG:

![logo](data:image/svg+xml;utf8,<svg xmlns="http://www.w3.org/2000/svg" width="200" height="80"><rect width="200" height="80" rx="12" fill="%231e88e5"/><text x="100" y="48" font-size="22" fill="white" text-anchor="middle">LOGO</text></svg>)

Local asset (inlined as data URI so every engine renders it):

![diagram](data:image/svg+xml;utf8,<svg xmlns="http://www.w3.org/2000/svg" width="320" height="160"><rect width="320" height="160" fill="%23fafafa" stroke="%23ccc"/><circle cx="80" cy="80" r="30" fill="%231e88e5"/><rect x="180" y="50" width="80" height="60" fill="%2343a047"/><line x1="110" y1="80" x2="180" y2="80" stroke="%23333" stroke-width="2"/><text x="160" y="145" font-size="14" text-anchor="middle" fill="%23333">diagram</text></svg>)

A second inline SVG to stress embedding:

![chart](data:image/svg+xml;utf8,<svg xmlns="http://www.w3.org/2000/svg" width="240" height="120"><polyline points="0,100 40,60 80,80 120,20 160,50 200,10 240,40" fill="none" stroke="%23e53935" stroke-width="3"/><rect x="0" y="100" width="240" height="20" fill="%23eeeeee"/></svg>)

## Complex formatting

### Nested table

| Outer | Inner table | Note |
| ----- | ----------- | ---- |
| A | a \| b \| c | nested pipes |
| B | 1 \| 2 \| 3 | second row |

### Definition list

Term 1
: Definition of term 1.

Term 2
: Definition of term 2, which can span
  multiple lines.

### Task list

- [x] Render headings
- [x] Render tables
- [ ] Achieve world peace
- [ ] Perfect pagination

### Footnote

Here is a statement with a footnote.[^1]

[^1]: This is the footnote text, explaining the statement above.

### Raw HTML + custom CSS (columns, boxes, watermark)

<div style="column-count:2; column-gap:24px">
  <p>This paragraph is laid out in two columns using raw HTML and the CSS
  <code>column-count</code> property, which only print-CSS aware engines handle well.
  It lets long body text flow naturally across the page width.</p>
  <p>Second column content continues here to demonstrate multi-column flow
  within a single block of styled HTML.</p>
</div>

<div style="border:2px solid #2e7d32;background:#e8f5e9;padding:12px;border-radius:8px">
  <strong>Info box:</strong> a styled callout rendered via raw HTML + CSS.
</div>

<div style="position:fixed;top:40%;left:0;right:0;text-align:center;color:#bbb;
            font-size:60px;transform:rotate(-30deg);opacity:0.25;z-index:0">
  DRAFT
</div>

> A blockquote callout with **bold**, *italic*, and `inline code`.

## Math

Inline: $a^2 + b^2 = c^2$.

Display:

$$
\sum_{i=1}^{n} i = \frac{n(n+1)}{2}
\qquad
\int_{a}^{b} f(x)\,dx = F(b) - F(a)
$$

## Volume

The following paragraphs repeat to create a long document that stresses
pagination, memory, and render time.

Lorem ipsum dolor sit amet, consectetur adipiscing elit. Praesent commodo
cursus magna, vel scelerisque nisl consectetur et. Donec ullamcorper nulla non
metus auctor fringilla. Vestibulum id ligula porta felis euismod semper.

Page two starts here with more filler text to verify page-break handling and
consistent styling across many pages of generated output from a single input.

<div style="page-break-before:always"></div>

Separate section after an explicit page break, confirming engines honor
`page-break-before`. Repeated content below increases the page count
substantially for a realistic heavy document.

Nullam quis risus eget urna mollis ornare vel eu leo. Cum sociis natoque
penatibus et magnis dis parturient montes, nascetur ridiculus mus.

(Repeat block continues with similar filler to reach several pages of output.)
