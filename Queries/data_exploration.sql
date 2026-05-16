-- =====================================================
-- FILE NAME: data_exploration.sql
-- PURPOSE: Understanding the dataset
-- =====================================================

-- Total number of records in the dataset

SELECT COUNT(*)
FROM walmart_sales;


-- View first 10 rows from dataset

SELECT *
FROM walmart_sales
LIMIT 10;


-- Check unique branches

SELECT DISTINCT branch
FROM walmart_sales;


-- Check unique cities

SELECT DISTINCT city
FROM walmart_sales;


-- Check unique product lines

SELECT DISTINCT product_line
FROM walmart_sales;


-- Check unique payment methods

SELECT DISTINCT payment
FROM walmart_sales;


-- Check unique customer types

SELECT DISTINCT customer_type
FROM walmart_sales;