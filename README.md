# Sales & Operations Analytics

An in-progress analytics project using Microsoft's AdventureWorks sample database to practice the analyst workflow: understanding a relational database, validating data, answering business questions with SQL, and communicating findings.

## Current status

The sales order tables are documented and their grain is checked (docs/data_dictionary.md, sql/02_sales_table_grain.sql). Join checks show that summing order totals after joining to order lines inflates sales about 24 times, and that summing line totals gives the correct figure (sql/03_join_checks.sql). Next: choose a business question and answer it with summaries by year and sales channel.

## Tools

- Microsoft SQL Server and T-SQL
- SQL Server Management Studio
- Git and GitHub

AdventureWorks is Microsoft sample data, not current data from a real company. Analysis and findings will be added after the data has been explored and validated.
