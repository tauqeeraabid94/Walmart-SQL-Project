CREATE TABLE walmart_sales (
    invoice_id VARCHAR(30),
    branch VARCHAR(5),
    city VARCHAR(30),
    customer_type VARCHAR(30),
    gender VARCHAR(10),
    product_line VARCHAR(100),
    unit_price NUMERIC,
    quantity INT,
    tax NUMERIC,
    total NUMERIC,
    date DATE,
    time TIME,
    payment VARCHAR(20),
    cogs NUMERIC,
    gross_income NUMERIC,
    rating NUMERIC
);

SELECT * FROM walmart_sales;

SELECT COUNT(*)
FROM walmart_sales;

SELECT *
FROM walmart_sales
LIMIT 10;

SELECT DISTINCT branch
FROM walmart_sales;

SELECT DISTINCT city
FROM walmart_sales;

SELECT DISTINCT product_line
FROM walmart_sales;

SELECT *
FROM walmart_sales
WHERE invoice_id IS NULL;

SELECT invoice_id, COUNT(*)
FROM walmart_sales
GROUP BY invoice_id
HAVING COUNT(*) > 1;

SELECT
    ROUND(SUM(total),2) AS total_revenue
FROM walmart_sales;

SELECT
    product_line,
    ROUND(SUM(total),2) AS total_sales
FROM walmart_sales
GROUP BY product_line
ORDER BY total_sales DESC;

SELECT
    branch,
    ROUND(SUM(total),2) AS revenue
FROM walmart_sales
GROUP BY branch
ORDER BY revenue DESC;

SELECT
    payment,
    COUNT(*) AS total_usage
FROM walmart_sales
GROUP BY payment
ORDER BY total_usage DESC;

SELECT
    gender,
    ROUND(SUM(total),2) AS sales
FROM walmart_sales
GROUP BY gender;

SELECT
    product_line,
    ROUND(AVG(rating),2) AS avg_rating
FROM walmart_sales
GROUP BY product_line
ORDER BY avg_rating DESC;

SELECT
    EXTRACT(MONTH FROM date) AS month,
    ROUND(SUM(total),2) AS revenue
FROM walmart_sales
GROUP BY month
ORDER BY month;

SELECT
CASE
    WHEN time <= '12:00:00' THEN 'Morning'
    WHEN time <= '17:00:00' THEN 'Afternoon'
    ELSE 'Evening'
END AS shift,
COUNT(*) AS total_orders
FROM walmart_sales
GROUP BY shift
ORDER BY total_orders DESC;

SELECT
    branch,
    product_line,
    ROUND(SUM(total),2) AS sales,
    RANK() OVER(
        PARTITION BY branch
        ORDER BY SUM(total) DESC
    ) AS rank
FROM walmart_sales
GROUP BY branch, product_line;

CREATE VIEW branch_sales_summary AS
SELECT
    branch,
    ROUND(SUM(total),2) AS revenue
FROM walmart_sales
GROUP BY branch;

SELECT *
FROM branch_sales_summary;

CREATE INDEX idx_product_line
ON walmart_sales(product_line);