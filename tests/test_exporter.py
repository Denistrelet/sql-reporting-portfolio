import tempfile
from pathlib import Path

import pytest

from src.report_exporter import load_query


@pytest.mark.parametrize(
    "report_name",
    ["monthly_revenue", "top_customers_by_usage", "at_risk_subscriptions"],
)
def test_load_query_existing(report_name: str):
    query = load_query(report_name)
    assert "SELECT" in query.upper()


def test_load_query_missing():
    with pytest.raises(FileNotFoundError):
        load_query("missing_report")
