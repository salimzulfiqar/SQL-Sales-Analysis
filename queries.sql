/*
SQL Sales Performance Analysis
Database: MySQL (XAMPP)
Table: train_cleaned

This file contains analytical queries used to extract
business insights from sales data.
*/

-- Total Sales
SELECT 
    SUM(sales) AS total_sales
FROM train_cleaned;

-- Sales by Region
SELECT 
    region,
    SUM(sales) AS total_sales
FROM train_cleaned
GROUP BY region
ORDER BY total_sales DESC;

-- Monthly Sales Trend
SELECT 
    order_year,
    order_month,
    SUM(sales) AS monthly_sales
FROM train_cleaned
GROUP BY order_year, order_month
ORDER BY order_year, order_month;

-- Top 10 States by Sales
SELECT 
    state,
    SUM(sales) AS total_sales
FROM train_cleaned
GROUP BY state
ORDER BY total_sales DESC
LIMIT 10;

-- Top 10 Customers
SELECT 
    customer_name,
    SUM(sales) AS total_sales
FROM train_cleaned
GROUP BY customer_name
ORDER BY total_sales DESC
LIMIT 10;

-- Sales by Category
SELECT 
    category,
    SUM(sales) AS total_sales
FROM train_cleaned
GROUP BY category
ORDER BY total_sales DESC;

-- Average Shipping Days by Shipping Mode
SELECT 
    ship_mode,
    AVG(shipping_days) AS avg_shipping_days
FROM train_cleaned
GROUP BY ship_mode
ORDER BY avg_shipping_days;
