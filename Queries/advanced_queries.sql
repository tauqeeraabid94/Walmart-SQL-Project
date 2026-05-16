-- =====================================================
-- FILE NAME: advanced_queries.sql
-- PURPOSE: Advanced SQL concepts
-- =====================================================


-- -----------------------------------------------------
-- Window Function:
-- Rank product lines within each branch
-- -----------------------------------------------------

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

-- Insight:
-- Shows top-performing product category in each branch.



-- -----------------------------------------------------
-- Create View:
-- Branch sales summary
-- -----------------------------------------------------

CREATE OR REPLACE VIEW branch_sales_summary AS

SELECT
    branch,
    ROUND(SUM(total),2) AS revenue

FROM walmart_sales

GROUP BY branch;

-- View created successfully.



-- -----------------------------------------------------
-- View Query
-- -----------------------------------------------------

SELECT *
FROM branch_sales_summary;



-- -----------------------------------------------------
-- Create Index:
-- Improve query performance
-- -----------------------------------------------------

CREATE INDEX IF NOT EXISTS idx_product_line

ON walmart_sales(product_line);

-- Insight:
-- Index improves search and filtering performance.