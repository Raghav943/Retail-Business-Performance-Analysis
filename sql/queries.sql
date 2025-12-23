-- Retail Business SQL Analysis
-- Dataset: Sample Superstore

-- 1. Total Sales and Total Profit
SELECT 
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM orders;

-- 2. Profit by Category
SELECT 
    Category,
    SUM(Profit) AS Total_Profit
FROM orders
GROUP BY Category
ORDER BY Total_Profit DESC;

-- 3. Sales by Region
SELECT 
    Region,
    SUM(Sales) AS Total_Sales
FROM orders
GROUP BY Region
ORDER BY Total_Sales DESC;

-- 4. Monthly Sales Trend
SELECT 
    strftime('%Y-%m', Order_Date) AS Month,
    SUM(Sales) AS Monthly_Sales
FROM orders
GROUP BY Month
ORDER BY Month;
