SELECT
  c.company_name,
  SUM(u.api_calls) AS total_api_calls,
  ROUND(SUM(u.data_gb), 2) AS total_data_gb
FROM usage_events u
JOIN customers c ON c.customer_id = u.customer_id
GROUP BY c.company_name
ORDER BY total_api_calls DESC
LIMIT 10;
