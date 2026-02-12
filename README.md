# SQL Reporting Portfolio Project

Build reusable SQL reports for client requests using PostgreSQL and Python automation.

## Stack
- PostgreSQL 16 (Docker)
- SQL (schema, seed, reusable reports)
- Python 3.12+ (CSV exporter)
- Pytest for basic validation

## Quick Start

```bash
cd /Users/denst/Projects/sql-reporting-portfolio
docker compose up -d
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
python src/report_exporter.py --report monthly_revenue --output out/monthly_revenue.csv
pytest
```

## Reports
- `monthly_revenue`
- `top_customers_by_usage`
- `at_risk_subscriptions`

## Outcome Target
- Reusable reporting pipeline for ad-hoc requests
- Faster turnaround with consistent query outputs
