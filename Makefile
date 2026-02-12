.PHONY: up down venv install test export

up:
	docker compose up -d

down:
	docker compose down

venv:
	python3 -m venv .venv

install:
	. .venv/bin/activate && pip install -r requirements.txt

test:
	. .venv/bin/activate && pytest

export:
	. .venv/bin/activate && python src/report_exporter.py --report monthly_revenue --output out/monthly_revenue.csv
