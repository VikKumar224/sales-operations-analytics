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
