-- Data quality checks on Sales.SalesOrderHeader

-- Check for NULLs in OrderDate, OnlineOrderFlag, and SubTotal (0 rows)
SELECT COUNT(*) AS rows_with_nulls
FROM Sales.SalesOrderHeader
WHERE OrderDate IS NULL
   OR OnlineOrderFlag IS NULL
   OR SubTotal IS NULL;

-- Check order status codes (all 31,465 rows are Status 5 = Shipped; no cancelled/rejected orders)
SELECT
    Status,
    COUNT(*) AS order_count
FROM Sales.SalesOrderHeader
GROUP BY Status
ORDER BY Status;

-- Check for zero or negative sales amounts
SELECT COUNT(*) AS non_positive_sales
FROM Sales.SalesOrderHeader
WHERE SubTotal <= 0;

--Check that TotalDue = SubTotal + TaxAmt + Freight across all 31,465 rows
SELECT COUNT(*) AS total_due_mismatches
FROM Sales.SalesOrderHeader
WHERE TotalDue <> SubTotal + TaxAmt + Freight;

