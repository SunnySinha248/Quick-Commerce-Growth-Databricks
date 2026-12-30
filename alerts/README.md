# High-priority business SQL alert

- Name: Quick-Commerce High-Priority Business Alerts
- Query: high_priority_business_alert.sql
- Compute: Serverless Starter Warehouse
- Condition: first row of high_priority_issues > 0
- Expected result: 4
- Original manually executed alert status: Triggered, with a configured notification destination recorded in execution history.
- Notification frequency: Once until status returns OK.
- Schedule: leave disabled for this static dataset; enable only if desired in a suitable workspace. No ongoing execution is required or claimed.

The four exceptions are Juice, Partner C, Bank Offer A, and Bank Offer B. Partner C contribution is deliberately unknown (null). The original alert configuration is documented here; recreate it in your workspace, rather than exposing private notification details.
