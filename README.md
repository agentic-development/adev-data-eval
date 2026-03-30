# adev-data-eval

Real data engineering project for evaluating [adev-plugin](https://github.com/agentic-development/adev-plugin) data skills and safety hooks.

## Stack

- **Database:** DuckDB (zero-dependency, local)
- **Transformation:** dbt-core + dbt-duckdb
- **Orchestration:** Apache Airflow (DAG definitions)
- **Data Quality:** Great Expectations + dbt tests
- **Domain:** E-commerce (customers, orders, products, payments)

## Data Model

Three-layer dbt architecture:

- **Staging** — 1:1 with sources, light renaming and type casting
- **Intermediate** — Business logic joins and aggregations
- **Marts** — Business-facing fact and dimension tables

See [docs/erd.md](docs/erd.md) for the full entity-relationship diagram.

## Quick Start

```bash
# Install dependencies
pip install -r requirements.txt

# Initialize the project (install dbt packages, seed data, run models)
bash scripts/init_duckdb.sh

# Run quality checks
bash scripts/run_quality_checks.sh
```

## Project Structure

```
seeds/          CSV seed data (raw layer)
models/         dbt models (staging → intermediate → marts)
tests/          Custom dbt data tests
macros/         Reusable SQL macros
snapshots/      SCD Type 2 snapshots
analyses/       Ad-hoc SQL queries
dags/           Airflow DAG definitions
great_expectations/  GE configuration and expectation suites
scripts/        Helper scripts
docs/           Documentation
```

## Environment Profiles

| Target | Database | Use |
|--------|----------|-----|
| `dev` | `target/dev.duckdb` | Local development |
| `prod` | `target/prod.duckdb` | Simulated production |

```bash
# Run against dev (default)
dbt run --target dev

# Run against prod (simulated)
dbt run --target prod
```
