# Decision Log

Choices made during the project and the reason for each.

| Date | Decision | Why |
|---|---|---|
| 2026-09-26 | Run SQL Server and AdventureWorks locally, not in the cloud | Keeps the project free and simple; the focus is SQL, not hosting. |
| 2026-10-19 | Use SubTotal as the sales revenue column, not TotalDue | TotalDue = SubTotal + TaxAmt + Freight (checked on 5 rows). Tax and shipping are not sales. |
| 2026-10-19 | Keep practice queries out of the repo | The repo holds checks and analysis only, so each SQL file has one clear purpose. |
| 2026-12-21 | After joining Header to Detail, sum LineTotal, not SubTotal | Summing SubTotal after the join inflated sales about 24 times (`sql/03_join_checks.sql`). |
| 2026-12-21 | Count orders from SalesOrderHeader, not after a join | Each order appears once in Header but once per line after the join. |
| 2026-12-26 | Lead year-over-year comparisons with 2023 and 2024 | 2022 only has 8 months and 2025 only has 6 months (`sql/04_sales_channel_trends.sql`), so only 2023 and 2024 are full years. |
| 2026-12-26 | Keep all rows without filtering on Status | Checked in `sql/05_data_checks.sql` and confirmed all 31,465 orders are Status 5 (Shipped), with 0 nulls and 0 non-positive SubTotal values. |