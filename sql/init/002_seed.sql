INSERT INTO customers (company_name, industry, region)
VALUES
  ('Northwind Energy', 'Energy', 'US'),
  ('BluePeak Finance', 'Finance', 'UK'),
  ('Greenline Retail', 'Retail', 'DE');

INSERT INTO subscriptions (customer_id, plan_name, monthly_cost, status, start_date, end_date)
VALUES
  (1, 'Enterprise', 1500.00, 'active', '2025-01-01', NULL),
  (2, 'Business', 900.00, 'active', '2025-06-01', NULL),
  (3, 'Business', 900.00, 'trial', '2026-01-01', NULL);

INSERT INTO usage_events (customer_id, event_date, api_calls, data_gb)
VALUES
  (1, '2026-01-10', 52000, 340.5),
  (1, '2026-01-20', 61000, 390.2),
  (2, '2026-01-14', 18000, 95.2),
  (2, '2026-01-25', 22000, 120.7),
  (3, '2026-01-18', 6000, 22.8);
