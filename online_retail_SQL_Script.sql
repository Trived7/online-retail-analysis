CREATE TABLE online_retail (
    Invoice         VARCHAR(20),
    StockCode       VARCHAR(20),
    Description     VARCHAR(255),
    Quantity        INTEGER,
    InvoiceDate     TIMESTAMP,
    UnitPrice       NUMERIC(10, 2),
    CustomerID      VARCHAR(20),
    Country         VARCHAR(100),
    Revenue         NUMERIC(10, 2)
);

SELECT COUNT(*) FROM online_retail;
SELECT * FROM online_retail LIMIT 10;

SELECT ROUND(SUM(Revenue)::numeric, 2) AS total_revenue
FROM online_retail;

SELECT 
    DATE_TRUNC('month', InvoiceDate) AS month,
    ROUND(SUM(Revenue)::numeric, 2) AS monthly_revenue
FROM online_retail
GROUP BY month
ORDER BY month;

SELECT 
    Country,
    ROUND(SUM(Revenue)::numeric, 2) AS total_revenue
FROM online_retail
GROUP BY Country
ORDER BY total_revenue DESC
LIMIT 10;

SELECT 
    Description,
    SUM(Quantity) AS total_quantity,
    ROUND(SUM(Revenue)::numeric, 2) AS total_revenue
FROM online_retail
GROUP BY Description
ORDER BY total_quantity DESC
LIMIT 10;

SELECT 
    CustomerID,
    ROUND(SUM(Revenue)::numeric, 2) AS total_revenue,
    COUNT(DISTINCT Invoice) AS total_orders
FROM online_retail
GROUP BY CustomerID
ORDER BY total_revenue DESC
LIMIT 10;