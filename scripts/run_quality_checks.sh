#!/usr/bin/env bash
set -euo pipefail

echo "==> Running dbt tests..."
dbt test --target dev

echo ""
echo "==> All quality checks passed!"
