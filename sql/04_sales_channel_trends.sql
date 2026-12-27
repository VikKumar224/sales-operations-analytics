-- Online vs. Salesperson orders and sales over time
-- Uses SalesOrderHeader only (one row = one order, so no join needed and no double counting)
-- Uses SubTotal for sales revenue so tax and shipping are not included

-- Overall split by channel (adds up to 31,465 orders and $109.85M)
SELECT
    CASE
        WHEN OnlineOrderFlag = 1 THEN 'Online'
        ELSE 'Salesperson'
    END AS sales_channel,
    COUNT(*) AS order_count,
    ROUND(SUM(SubTotal), 2) AS total_sales,
    ROUND(AVG(SubTotal), 2) AS avg_order_value
FROM Sales.SalesOrderHeader
GROUP BY OnlineOrderFlag;

-- Check date range per year (2022 = 8 months, 2025 = 6 months; only 2023-2024 are full years)
SELECT
    YEAR(OrderDate) AS order_year,
    MIN(OrderDate) AS first_order_date,
    MAX(OrderDate) AS last_order_date,
    COUNT(DISTINCT MONTH(OrderDate)) AS months_with_orders
FROM Sales.SalesOrderHeader
GROUP BY YEAR(OrderDate)
ORDER BY order_year;

-- Orders, sales, and avg order value by year and channel
SELECT
    YEAR(OrderDate) AS order_year,
    CASE
        WHEN OnlineOrderFlag = 1 THEN 'Online'
        ELSE 'Salesperson'
    END AS sales_channel,
    COUNT(*) AS order_count,
    ROUND(SUM(SubTotal), 2) AS total_sales,
    ROUND(AVG(SubTotal), 2) AS avg_order_value
FROM Sales.SalesOrderHeader
GROUP BY
    YEAR(OrderDate),
    OnlineOrderFlag
ORDER BY
    order_year,
    sales_channel;

-- Online % share of orders (71.3% -> 94.6%) and sales (26.7% -> 41.6%) by year
SELECT
    YEAR(OrderDate) AS order_year,
    COUNT(*) AS total_orders,
    ROUND(
        SUM(CASE WHEN OnlineOrderFlag = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        1
    ) AS online_order_share_pct,
    ROUND(
        SUM(CASE WHEN OnlineOrderFlag = 1 THEN SubTotal ELSE 0 END) * 100.0 / SUM(SubTotal),
        1
    ) AS online_sales_share_pct
FROM Sales.SalesOrderHeader
GROUP BY YEAR(OrderDate)
ORDER BY order_year;