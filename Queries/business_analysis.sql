-- =====================================================
-- FILE NAME: business_analysis.sql
-- PURPOSE: Business insights and KPI analysis
-- =====================================================

-- -----------------------------------------------------
-- Business Question:
-- What is the total revenue generated?
-- -----------------------------------------------------

SELECT
    ROUND(SUM(total),2) AS total_revenue
FROM walmart_sales;

-- Insight:
-- This query shows overall sales revenue generated.


-- -----------------------------------------------------
-- Business Question:
-- Which product line generated highest sales?
-- -----------------------------------------------------

SELECT
    product_line,
    ROUND(SUM(total),2) AS total_sales
FROM walmart_sales
GROUP BY product_line
ORDER BY total_sales DESC;

-- Insight:
-- Identifies the highest revenue generating category.


-- -----------------------------------------------------
-- Business Question:
-- Which branch generated highest revenue?
-- -----------------------------------------------------

SELECT
    branch,
    ROUND(SUM(total),2) AS revenue
FROM walmart_sales
GROUP BY branch
ORDER BY revenue DESC;

-- Insight:
-- Helps identify best performing branch.


-- -----------------------------------------------------
-- Business Question:
-- Which payment method is used most?
-- -----------------------------------------------------

SELECT
    payment,
    COUNT(*) AS total_usage
FROM walmart_sales
GROUP BY payment
ORDER BY total_usage DESC;

-- Insight:
-- Shows customer payment preference.


-- -----------------------------------------------------
-- Business Question:
-- What are total sales by gender?
-- -----------------------------------------------------

SELECT
    gender,
    ROUND(SUM(total),2) AS sales
FROM walmart_sales
GROUP BY gender;

-- Insight:
-- Helps compare purchasing behavior by gender.


-- -----------------------------------------------------
-- Business Question:
-- Which product line has highest average rating?
-- -----------------------------------------------------

SELECT
    product_line,
    ROUND(AVG(rating),2) AS avg_rating
FROM walmart_sales
GROUP BY product_line
ORDER BY avg_rating DESC;

-- Insight:
-- Shows customer satisfaction by product category.


-- -----------------------------------------------------
-- Business Question:
-- How does revenue vary month by month?
-- -----------------------------------------------------

SELECT
    EXTRACT(MONTH FROM date) AS month,
    ROUND(SUM(total),2) AS revenue
FROM walmart_sales
GROUP BY month
ORDER BY month;

-- Insight:
-- Helps identify highest revenue month.


-- -----------------------------------------------------
-- Business Question:
-- Which shift receives highest number of orders?
-- -----------------------------------------------------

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

-- Insight:
-- Identifies busiest sales time during the day.