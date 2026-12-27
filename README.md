# Sales & Operations Analytics

An analytics project using Microsoft's AdventureWorks sample database to practice the analyst workflow: understanding a relational database, validating data, answering business questions with SQL, and communicating findings.

## Main finding (2023–2024)

Most orders are placed online, but salesperson orders still bring in most of the revenue (`sql/04_sales_channel_trends.sql`).

- **2023 (3,830 orders):** Online made up **71.5%** of orders (2,737) but **20.2%** of sales ($6.37M, $2,328 average order). Salesperson orders made up **79.8%** of sales ($25.23M, $23,086 average order).
- **2024 (14,244 orders):** Online grew to **88.8%** of orders (12,646) and **24.7%** of sales ($10.78M, $853 average order). Salesperson orders still drove **75.3%** of sales ($32.89M, $20,582 average order).
- **Date note:** 2022 (8 months) and 2025 (6 months) are partial years, so year-over-year comparisons lead with 2023 and 2024.

## Data validation

- **Grain and joins:** Documented the sales order tables and proved their grain (`docs/data_dictionary.md`, `sql/02_sales_table_grain.sql`). Join checks show that summing `SubTotal` after joining to order lines inflates sales about 24 times ($2.6B vs. $109.8M), while summing `LineTotal` gives the correct figure (`sql/03_join_checks.sql`).
- **Quality checks:** Verified `Sales.SalesOrderHeader` before reporting totals (`sql/05_data_checks.sql`): 0 nulls in key columns, 0 orders with `SubTotal <= 0`, 0 `TotalDue` math mismatches across all 31,465 rows, and all 31,465 orders are `Status = 5` (Shipped).

## Repository guide

- `sql/00_environment_check.sql` — SQL Server and database check
- `sql/01_database_inventory.sql` — Table row counts, columns, and foreign keys
- `sql/02_sales_table_grain.sql` — Header vs. detail grain checks
- `sql/03_join_checks.sql` — Join fan out / double counting check
- `sql/04_sales_channel_trends.sql` — Online vs. salesperson orders, sales, and average order value by year
- `sql/05_data_checks.sql` — Null, status, non-positive sales, and `TotalDue` checks
- `docs/` — Data dictionary, decision log, and project journal

## Tools

- Microsoft SQL Server and T-SQL
- SQL Server Management Studio
- Git and GitHub

AdventureWorks is Microsoft sample data, not current data from a real company.