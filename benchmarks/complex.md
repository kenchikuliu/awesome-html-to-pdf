# Benchmark Sample: Complex Markdown File

This is a **highly complex** Markdown document designed to stress-test HTML-to-PDF rendering engines. It contains images, complex tables, many code blocks, inline HTML, and nested blockquotes.

## 1. Imagery and Media
Rendering images forces the engine to handle network requests (if remote) or base64 decoding (if local), and allocate proper spacing.

![A random placeholder image](https://picsum.photos/800/400)
<img src="https://picsum.photos/800/400?grayscale" alt="Another placeholder" style="border: 5px solid #333; border-radius: 10px; width: 100%;">

## 2. Large Data Tables
Engines must calculate column widths across page breaks for tables.

| ID | Username | Role | Email | Status | Last Login | Permissions |
|----|----------|------|-------|--------|------------|-------------|
| 1 | admin | SuperAdmin | admin@example.com | Active | 2024-01-01 | ALL |
| 2 | user_1 | Member | user1@example.com | Pending | 2024-02-15 | READ |
| 3 | user_2 | Member | user2@example.com | Active | 2024-03-10 | READ, WRITE |
| 4 | dev_1 | Developer | dev1@example.com | Active | 2024-03-20 | READ, WRITE, EXECUTE |
| 5 | guest_1 | Guest | guest1@example.com | Inactive| 2023-12-01 | NONE |
| 6 | admin_2 | Admin | admin2@example.com | Active | 2024-04-01 | ALL |
| 7 | user_3 | Member | user3@example.com | Active | 2024-04-05 | READ |
| 8 | user_4 | Member | user4@example.com | Banned | 2024-01-10 | NONE |

## 3. Deeply Nested Blockquotes and Lists

> Level 1 Quote: The quick brown fox
>> Level 2 Quote: Jumps over the lazy
>>> Level 3 Quote: Dog.
>>>> Level 4 Quote: *And the dog woke up.*

* Unordered List Item A
  * Sub-item A.1
    * Sub-sub-item A.1.1
      1. Numbered item inside unordered list
      2. Another numbered item
  * Sub-item A.2
* Unordered List Item B

## 4. Heavy Code Blocks (Syntax Highlighting)

### Python (Algorithms)
```python
def fibonacci_memo(n, memo={}):
    if n in memo: return memo[n]
    if n <= 2: return 1
    memo[n] = fibonacci_memo(n-1, memo) + fibonacci_memo(n-2, memo)
    return memo[n]

print([fibonacci_memo(i) for i in range(1, 100)])
```

### Rust (Systems)
```rust
use std::thread;
use std::time::Duration;

fn main() {
    let handle = thread::spawn(|| {
        for i in 1..10 {
            println!("hi number {} from the spawned thread!", i);
            thread::sleep(Duration::from_millis(1));
        }
    });

    for i in 1..5 {
        println!("hi number {} from the main thread!", i);
        thread::sleep(Duration::from_millis(1));
    }

    handle.join().unwrap();
}
```

### Web (HTML/JS/CSS)
```html
<!DOCTYPE html>
<html>
<head>
<style>
.container {
  display: flex;
  justify-content: center;
  align-items: center;
  height: 100vh;
  background-color: #f0f0f0;
}
.box {
  width: 100px;
  height: 100px;
  background-color: red;
  transition: transform 0.3s;
}
.box:hover {
  transform: scale(1.5) rotate(45deg);
}
</style>
</head>
<body>
  <div class="container">
    <div class="box" onclick="alert('Clicked!')"></div>
  </div>
</body>
</html>
```

## 5. Inline Formatting and Math
This checks if the engine handles standard inline elements:
You can use **bold**, *italic*, ~~strikethrough~~, `inline code`, and [links](https://github.com).
Some engines support MathJax or KaTeX out of the box: $E=mc^2$ or $\int_0^\infty x^2 dx$.

---
**End of Benchmark Sample**
