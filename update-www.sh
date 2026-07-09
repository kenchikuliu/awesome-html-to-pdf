#!/usr/bin/env bash
# Re-run the Markdown->PDF benchmarks and refresh the MkDocs site content.
# Usage: ./update-www.sh
set -uo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo ">> Running benchmarks..."
( cd "$ROOT/benchmarks" && ./run.sh )

echo ">> Syncing content into ./www ..."
cp "$ROOT/README.md"                       "$ROOT/www/docs/index.md"
cp "$ROOT/benchmarks/README.md"            "$ROOT/www/docs/benchmarks/index.md"
cp "$ROOT/benchmarks/results.md"           "$ROOT/www/docs/benchmarks/results.md"

echo ">> Building MkDocs site..."
( cd "$ROOT/www" && mkdocs build )

echo ">> Done. Site is in www/site (serve with: cd www && mkdocs serve -a 0.0.0.0:8000)"
