CREATE TABLE customers (
  customer_id SERIAL PRIMARY KEY,
  company_name TEXT NOT NULL,
  industry TEXT NOT NULL,
  region TEXT NOT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE subscriptions (
  subscription_id SERIAL PRIMARY KEY,
  customer_id INT NOT NULL REFERENCES customers(customer_id),
  plan_name TEXT NOT NULL,
  monthly_cost NUMERIC(10,2) NOT NULL,
  status TEXT NOT NULL,
  start_date DATE NOT NULL,
  end_date DATE
);

CREATE TABLE usage_events (
  event_id SERIAL PRIMARY KEY,
  customer_id INT NOT NULL REFERENCES customers(customer_id),
  event_date DATE NOT NULL,
  api_calls INT NOT NULL,
  data_gb NUMERIC(10,2) NOT NULL
);
