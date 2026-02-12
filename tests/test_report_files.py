from pathlib import Path


PROJECT_DIR = Path(__file__).resolve().parent.parent
REPORTS_DIR = PROJECT_DIR / "sql" / "reports"


def test_expected_report_files_exist():
    expected = {
        "monthly_revenue.sql",
        "top_customers_by_usage.sql",
        "at_risk_subscriptions.sql",
    }
    actual = {p.name for p in REPORTS_DIR.glob("*.sql")}
    assert expected.issubset(actual)
