#!/usr/bin/env bash
set -euo pipefail

echo "==> Installing dbt packages..."
dbt deps --target dev

echo "==> Loading seed data into DuckDB..."
dbt seed --target dev

echo "==> Running all models..."
dbt run --target dev

echo "==> Running snapshots..."
dbt snapshot --target dev

echo "==> Done! DuckDB database created at target/dev.duckdb"
