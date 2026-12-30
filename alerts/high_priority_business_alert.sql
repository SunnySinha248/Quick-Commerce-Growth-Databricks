-- Databricks SQL Alert: Quick-Commerce High-Priority Business Alerts
-- Condition: first row, high_priority_issues > 0
-- Expected result: 4. Original manual evaluation returned Triggered.
SELECT COUNT(*) AS high_priority_issues
FROM workspace.quick_commerce_gold.business_alerts;
