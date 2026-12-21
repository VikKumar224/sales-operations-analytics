-- The join returns one row per Detail line, and each orders Header info repeats on all of its lines. 
--So it matches Details 121,317 not Header's 31,465
SELECT COUNT(*) AS joined_row_count
FROM Sales.SalesOrderHeader AS h
JOIN Sales.SalesOrderDetail AS d
	ON h.SalesOrderID = d.SalesOrderID;

--Total sales before tax and shipping on all orders ($109,846,381 total_sales)
SELECT SUM(SubTotal) AS total_sales
FROM Sales.SalesOrderHeader;

-- Intentionally wrong: sums Header SubTotal after the join.
-- The join fans out each order into its lines, so SubTotal repeats on every line and gets added multiple times.
-- Result: $2,596,470,456 vs the true $109,846,381 (about 24x too high).
SELECT SUM(h.SubTotal) AS total_sales_after_join
FROM Sales.SalesOrderHeader AS h
JOIN Sales.SalesOrderDetail AS d
	ON h.SalesOrderID = d.SalesOrderID;

-- Accurate total revenue: sums at the line-item grain so order subtotals aren't double counted ($109,846,381)
SELECT SUM(d.LineTotal) AS total_line_sales
FROM Sales.SalesOrderHeader AS h
JOIN Sales.SalesOrderDetail AS d
    ON h.SalesOrderID = d.SalesOrderID;