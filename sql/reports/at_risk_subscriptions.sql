SELECT
  c.company_name,
  s.plan_name,
  s.status,
  COALESCE(SUM(u.api_calls), 0) AS last_30d_api_calls
FROM subscriptions s
JOIN customers c ON c.customer_id = s.customer_id
LEFT JOIN usage_events u
  ON u.customer_id = c.customer_id
 AND u.event_date >= CURRENT_DATE - INTERVAL '30 days'
GROUP BY c.company_name, s.plan_name, s.status
HAVING s.status = 'trial' OR COALESCE(SUM(u.api_calls), 0) < 10000
ORDER BY last_30d_api_calls ASC;
