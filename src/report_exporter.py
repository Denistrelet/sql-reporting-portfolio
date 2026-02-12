#!/usr/bin/env python3
import argparse
import csv
from pathlib import Path

import psycopg

BASE_DIR = Path(__file__).resolve().parent.parent
REPORTS_DIR = BASE_DIR / "sql" / "reports"


def load_query(report_name: str) -> str:
    report_path = REPORTS_DIR / f"{report_name}.sql"
    if not report_path.exists():
        raise FileNotFoundError(f"Report not found: {report_path}")
    return report_path.read_text(encoding="utf-8")


def export_report(report_name: str, output_file: str) -> None:
    query = load_query(report_name)
    conn = psycopg.connect(
        "host=localhost port=5433 dbname=customer_data user=report_user password=report_pass"
    )
    with conn, conn.cursor() as cur:
        cur.execute(query)
        rows = cur.fetchall()
        headers = [d.name for d in cur.description]

    output_path = Path(output_file)
    output_path.parent.mkdir(parents=True, exist_ok=True)
    with output_path.open("w", newline="", encoding="utf-8") as f:
        writer = csv.writer(f)
        writer.writerow(headers)
        writer.writerows(rows)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Export SQL report to CSV")
    parser.add_argument("--report", required=True, help="report file name without .sql")
    parser.add_argument("--output", required=True, help="output CSV path")
    args = parser.parse_args()

    export_report(args.report, args.output)
    print(f"Report '{args.report}' exported to {args.output}")
