
/*
===============================================================================
Script: Gold Layer Data Quality Validation
===============================================================================
Overview:
    This script checks the reliability and consistency of data prepared in
    the Gold Layer of the Retail Sales Data Warehouse.

    It verifies that dimension keys are unique and that fact records are
    correctly connected to their corresponding dimension records.

Validation Areas:
    - Checking duplicate surrogate keys in customer dimensions.
    - Checking duplicate surrogate keys in product dimensions.
    - Verifying relationships between fact and dimension views.
    - Identifying sales records with missing customer or product references.

Execution Guidelines:
    - Run these checks after creating and loading the Gold Layer views.
    - Review unexpected results to identify possible data model issues.
    - Resolve any inconsistencies before using the data for reporting
      and business analysis.
===============================================================================
*/

-- ====================================================================
-- Checking 'gold.dim_customers'
-- ====================================================================
-- Check for Uniqueness of Customer Key in gold.dim_customers
-- Expectation: No results
SELECT
    customer_key,
    COUNT(*) AS duplicate_count
FROM gold.dim_customers
GROUP BY customer_key
HAVING COUNT(*) > 1;

-- ====================================================================
-- Checking 'gold.dim_products'
-- ====================================================================
-- Check for Uniqueness of Product Key in gold.dim_products
-- Expectation: No results
SELECT
    product_key,
    COUNT(*) AS duplicate_count
FROM gold.dim_products
GROUP BY product_key
HAVING COUNT(*) > 1;

-- ====================================================================
-- Checking 'gold.fact_sales'
-- ====================================================================
-- Check the data model connectivity between fact and dimensions
SELECT *
FROM gold.fact_sales fs
LEFT JOIN gold.dim_customers ds
ON ds.customer_key = fs.customer_key
LEFT JOIN gold.dim_products dp
ON dp.product_key = fs.product_key
WHERE dp.product_key IS NULL OR ds.customer_key IS NULL
