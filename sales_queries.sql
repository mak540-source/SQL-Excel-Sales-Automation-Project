-- Excel + SQL Sales Automation Project
-- Recreated SQL source file based on the project workbook data.
-- This script creates a sales reporting table, inserts sample records, and includes analysis queries used for KPI reporting.

DROP TABLE IF EXISTS sales_data;

CREATE TABLE sales_data (
    order_item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    customer_id INT,
    sales_rep_id INT,
    order_date DATE,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2),
    stock_quantity INT,
    rep_name VARCHAR(100),
    region VARCHAR(50),
    hire_date DATE,
    sales_amount DECIMAL(12,2)
);

INSERT INTO sales_data (
    order_item_id
) VALUES
;


-- 1. Total sales and order line count
SELECT
    ROUND(SUM(sales_amount), 2) AS total_sales,
    COUNT(*) AS order_line_count,
    COUNT(DISTINCT order_id) AS unique_orders
FROM sales_data;

-- 2. Monthly sales trend
SELECT
    EXTRACT(YEAR FROM order_date) AS sales_year,
    EXTRACT(MONTH FROM order_date) AS sales_month,
    ROUND(SUM(sales_amount), 2) AS monthly_sales
FROM sales_data
GROUP BY EXTRACT(YEAR FROM order_date), EXTRACT(MONTH FROM order_date)
ORDER BY sales_year, sales_month;

-- 3. Sales by product category
SELECT
    category,
    ROUND(SUM(sales_amount), 2) AS total_sales
FROM sales_data
GROUP BY category
ORDER BY total_sales DESC;

-- 4. Sales by region
SELECT
    region,
    ROUND(SUM(sales_amount), 2) AS total_sales
FROM sales_data
GROUP BY region
ORDER BY total_sales DESC;

-- 5. Top sales representative
SELECT
    rep_name,
    region,
    ROUND(SUM(sales_amount), 2) AS total_sales
FROM sales_data
GROUP BY rep_name, region
ORDER BY total_sales DESC
LIMIT 1;

-- 6. Best-selling product by revenue
SELECT
    product_name,
    ROUND(SUM(sales_amount), 2) AS total_sales
FROM sales_data
GROUP BY product_name
ORDER BY total_sales DESC
LIMIT 1;

-- 7. Top 10 products by sales revenue
SELECT
    product_name,
    category,
    ROUND(SUM(sales_amount), 2) AS total_sales
FROM sales_data
GROUP BY product_name, category
ORDER BY total_sales DESC
LIMIT 10;

-- 8. Average order-line value by category
SELECT
    category,
    ROUND(AVG(sales_amount), 2) AS average_order_line_value
FROM sales_data
GROUP BY category
ORDER BY average_order_line_value DESC;
