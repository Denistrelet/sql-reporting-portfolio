SELECT
  DATE_TRUNC('month', CURRENT_DATE)::date AS month,
  SUM(monthly_cost) AS recurring_revenue
FROM subscriptions
WHERE status IN ('active', 'trial');
