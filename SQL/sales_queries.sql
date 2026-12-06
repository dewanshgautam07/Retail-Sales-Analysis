-- ==========================================================
-- RETAIL SALES ANALYSIS PROJECT (SQL)
-- ==========================================================

CREATE DATABASE IF NOT EXISTS retail_sales_db;
USE retail_sales_db;

CREATE TABLE retail_sales (
    Order_ID VARCHAR(20),
    Order_Date DATE,
    City VARCHAR(50),
    Category VARCHAR(50),
    Product VARCHAR(100),
    Quantity INT,
    Unit_Price INT,
    Total_Sales INT,
    Payment_Mode VARCHAR(50)
);

-- 1. Data Cleaning: Standardize City and Payment_Mode capitalization
SET SQL_SAFE_UPDATES = 0;

UPDATE retail_sales
SET City = CONCAT(UPPER(LEFT(City, 1)), LOWER(SUBSTRING(City, 2)));

UPDATE retail_sales
SET Payment_Mode = 'UPI'
WHERE LOWER(Payment_Mode) = 'upi';

-- 2. Overall Sales KPIs
SELECT 
    SUM(Total_Sales) AS Total_Revenue,
    COUNT(Order_ID) AS Total_Orders,
    SUM(Quantity) AS Total_Units_Sold,
    ROUND(AVG(Total_Sales), 2) AS Average_Order_Value
FROM retail_sales;

-- 3. Total Sales by Category
SELECT 
    Category,
    SUM(Total_Sales) AS Category_Sales,
    COUNT(Order_ID) AS Orders_Count
FROM retail_sales
GROUP BY Category
ORDER BY Category_Sales DESC;

-- 4. City-wise Sales Performance
SELECT 
    City,
    SUM(Total_Sales) AS City_Sales,
    SUM(Quantity) AS Units_Sold
FROM retail_sales
GROUP BY City
ORDER BY City_Sales DESC;

-- 5. Most Preferred Payment Mode
SELECT 
    Payment_Mode,
    COUNT(Order_ID) AS Total_Transactions,
    SUM(Total_Sales) AS Total_Amount
FROM retail_sales
GROUP BY Payment_Mode
ORDER BY Total_Transactions DESC;
