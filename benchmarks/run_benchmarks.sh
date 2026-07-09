#!/bin/bash

# Ensure we are in the benchmarks directory
cd "$(dirname "$0")"

echo "Generating Sample Markdown file..."
cat << 'EOF' > simple.md
# Simple Benchmark File

This is a test file to benchmark Markdown to PDF rendering speeds.

## Features
* **Bold Text**
* *Italic Text*
* [Link to GitHub](https://github.com)

### Code Block
```javascript
function helloWorld() {
  console.log("Hello, PDF!");
}
```

### Table
| Tool | Language |
| --- | --- |
| md-to-pdf | Node.js |
| marp-cli | Node.js |

EOF

echo "==== Starting Benchmarks ===="
echo ""

# Function to run and time a command
run_bench() {
  TOOL_NAME=$1
  CMD=$2
  
  echo "Running: $TOOL_NAME"
  
  # Clear existing PDF if any to ensure fresh generation
  rm -f *.pdf
  
  # Time the execution
  start=$(date +%s%3N)
  eval $CMD > /dev/null 2>&1
  EXIT_CODE=$?
  end=$(date +%s%3N)
  
  duration=$((end-start))
  
  if [ $EXIT_CODE -eq 0 ]; then
    echo "✅ Success! Time: ${duration}ms"
  else
    echo "❌ Failed! (Exit Code: $EXIT_CODE)"
  fi
  echo "-----------------------------------"
}

run_bench "md-to-pdf" "npx md-to-pdf simple.md"
run_bench "markdown-pdf" "npx markdown-pdf simple.md -o out.pdf"
run_bench "marp-cli" "npx @marp-team/marp-cli simple.md -o out.pdf --pdf"
run_bench "mdpdf" "npx mdpdf simple.md"

echo "Benchmarks complete."
