-- =====================================================
-- FILE NAME: data_cleaning.sql
-- PURPOSE: Checking data quality
-- =====================================================

-- Check null values in invoice_id column

SELECT *
FROM walmart_sales
WHERE invoice_id IS NULL;


-- Check duplicate invoice IDs

SELECT
    invoice_id,
    COUNT(*)
FROM walmart_sales
GROUP BY invoice_id
HAVING COUNT(*) > 1;


-- Check rows where total sales is null

SELECT *
FROM walmart_sales
WHERE total IS NULL;


-- Check rows where quantity is null

SELECT *
FROM walmart_sales
WHERE quantity IS NULL;


-- Check rows where rating is null

SELECT *
FROM walmart_sales
WHERE rating IS NULL;