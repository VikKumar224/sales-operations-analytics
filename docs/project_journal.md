# Project Journal

## 2026-10-10 — AdventureWorks database inventory

### Work completed

- Continued from the existing setup: SQL Server and SSMS are installed, `AdventureWorks2025` is restored, and the project repository is in place.
- Updated the README to reflect the current SQL Server/T-SQL project stack.
- Expanded `sql/01_database_inventory.sql` to report table row counts and column counts, column names and data types, nullability, and foreign-key relationships.
- Ran the expanded inventory successfully in SSMS with `AdventureWorks2025` selected. The earlier table-name query returned 72 tables. The expanded script produced its three result sets.

### What I learned

The inventory describes the database structure; it does not display every stored data value or answer a business question. The row counts come from SQL Server catalog metadata, so they are useful for exploration and can be checked with exact counts later if needed. Foreign keys reveal declared table relationships, but I still need to understand each table's grain and business meaning before joining data for analysis.

### Next step

Inspect a focused set of sales tables, starting with `Sales.SalesOrderHeader` and `Sales.SalesOrderDetail`. Record their important columns, keys, relationships, row grain, and business meaning in `docs/data_dictionary.md` before writing business-analysis queries.


## 2026-12-22 — Grain checks, data dictionary, basic queries, and joins

### Work completed

- Proved the grain of `Sales.SalesOrderHeader` (one row = one order) and `Sales.SalesOrderDetail` (one row = one product line) with row and distinct counts (`sql/02_sales_table_grain.sql`).
- Wrote `docs/data_dictionary.md` with grain, keys, relationships, key columns, and the double-counting risk.
- Practiced SELECT, WHERE, AND/OR, date ranges, and ORDER BY on SalesOrderHeader.
- Joined Header to Detail and checked the result (`sql/03_join_checks.sql`): the join returns 121,317 rows, summing SubTotal after the join gives $2.6 billion instead of $109.8 million, and summing LineTotal gives the correct $109.8 million.
- Moved the project to a new PC and confirmed the database and repo files matched.

### What I learned

- Grain is the claim and the duplicate check is the proof. Header and Detail got opposite results on the same COUNT vs COUNT(DISTINCT) test, which is how I knew one row is an order in one table and a product line in the other.
- A join fans out each order into its lines, so order-level amounts like SubTotal repeat on every line. Summing SubTotal after the join made sales about 24 times too high, not 4, because the biggest orders also have the most lines. I sum LineTotal instead.
- Checking whether a number makes sense catches mistakes. I caught a missing zero in a WHERE filter because the count looked too high, and I predicted the join would return 31,465 rows before it returned 121,317, which showed me how joins actually work.

### Next step

Step 4: learn GROUP BY, pick a business question (for example, online vs. salesperson orders over time), and answer it with summaries from SalesOrderHeader.


## 2026-12-26 — Channel trends and data quality checks

### Work completed

- Analyzed online vs. salesperson orders, total sales, average order value, and yearly share on `Sales.SalesOrderHeader` (`sql/04_sales_channel_trends.sql`).
- Checked date ranges by year and confirmed 2022 (8 months) and 2025 (6 months) are partial years, while 2023 and 2024 are full 12-month years.
- Ran data quality checks (`sql/05_data_checks.sql`) on `Sales.SalesOrderHeader`: 0 nulls in key columns, 0 rows with `SubTotal <= 0`, 0 `TotalDue` math mismatches across all 31,465 rows, and all 31,465 orders are `Status = 5` (Shipped).
- Updated `README.md`, `docs/data_dictionary.md`, and `docs/decision_log.md` with the verified 2023–2024 findings and removed unused empty folders.

### What I learned

- Checking date ranges before comparing yearly totals matters without that check, 2022 and 2025 would look like huge swings just because they are missing months.
- Order count and revenue tell two different stories. From 2023 to 2024, online orders jumped from 71.5% to 88.8% of total orders, but average online order size dropped from $2,328 to $853. Salesperson orders averaged ~$20.6k in 2024, so they still brought in 75.3% of revenue.
- Running basic data checks (nulls, status codes, negative amounts, and full table math) before reporting numbers makes it easy to back up the results instead of assuming the table is clean.

### Next step

Build on these verified SQL outputs—either by adding a second business question in SQL (like product categories or territories) or moving the clean summaries into Excel/Power BI.