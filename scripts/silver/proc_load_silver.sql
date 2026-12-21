/*
===============================================================================
Stored Procedure: Load Silver Layer
===============================================================================
Script Purpose:
    This stored procedure loads data from the Bronze Layer into the Silver
    Layer by cleaning, standardizing, and transforming raw CRM and ERP data.

    It performs the following operations:
    - Truncates existing data from Silver Layer tables before loading.
    - Removes duplicate customer records using ROW_NUMBER().
    - Cleans customer names by removing unnecessary spaces.
    - Standardizes marital status, gender, product lines, and country names.
    - Extracts category IDs and product keys from product information.
    - Handles missing and invalid product costs.
    - Calculates product end dates using the LEAD() function.
    - Validates and converts sales dates into proper DATE format.
    - Corrects invalid sales amounts and product prices.
    - Standardizes ERP customer IDs, birth dates, and gender values.
    - Removes duplicate ERP location records.
    - Tracks individual table loading durations and total batch duration.
    - Handles errors using TRY...CATCH.

Tables Loaded:
    CRM Tables:
        - silver.crm_cust_info
        - silver.crm_prd_info
        - silver.crm_sales_details

    ERP Tables:
        - silver.erp_cust_az12
        - silver.erp_loc_a101
        - silver.erp_px_cat_g1v2

Usage Example:
    EXEC silver.load_silver;

Important Notes:
    - Existing Silver Layer data is truncated before loading new records.
    - Ensure the Bronze Layer tables contain the required source data.
    - The procedure should be executed after the Bronze Layer loading process.
    - Any changes to existing Silver data should be tested before execution.

===============================================================================
*/
EXEC silver.load_silver

CREATE OR ALTER PROCEDURE silver.load_silver AS 
BEGIN
	-- Declare variables to track individual table loading time
	-- and the total Silver Layer loading time.
	DECLARE 
		@start_time DATETIME, 
		@end_time DATETIME, 
		@batch_start_time DATETIME, 
		@batch_end_time DATETIME
	BEGIN TRY
		
		-- Record the start time of the complete Silver Layer loading process.
		SET @batch_start_time = GETDATE()

		-- Display the starting message.
		PRINT '========================================================'
		PRINT 'LOADING SILVER LAYER'
		PRINT '========================================================'

		PRINT '--------------------------------------------------------'
		PRINT 'Laoding CRM Tables'
		PRINT '--------------------------------------------------------'

		-- Record the starting time of product data loading.
		SET @start_time = GETDATE();
		PRINT '>>Truncating Table: silver.crm_cust_info'
		-- Remove existing product records before reloading.
		TRUNCATE TABLE silver.crm_cust_info
		PRINT '>>Inserting Data Into: silver.crm_cust_info'

		-- Insert cleaned customer information into the Silver Layer.
		INSERT INTO silver.crm_cust_info(
			cst_id,
			cst_key,
			cst_firstname,	   
			cst_lastname,	   
			cst_marital_status, 
			cst_gndr,		   
			cst_create_date  
		)

		SELECT
			cst_id,
			cst_key,
			-- Remove unnecessary spaces from customer names.
			TRIM(cst_firstname) AS cst_firstname,
			TRIM(cst_lastname) AS cst_lastname,
			-- Convert marital status codes into readable descriptions.
			CASE UPPER(TRIM(cst_marital_status))
				WHEN 'S' THEN 'Single'
				WHEN 'M' THEN 'Married'
				ELSE 'N/A'
			END cst_marital_status,
			-- Convert gender codes into readable descriptions.
			CASE UPPER(TRIM(cst_gndr))
				WHEN 'F' THEN 'Female'
				WHEN 'M' THEN 'Male'
				ELSE 'N/A'
			END cst_gndr,
			cst_create_date
		FROM (
			SELECT 
				*,
				ROW_NUMBER() OVER(PARTITION BY cst_id ORDER BY cst_create_date DESC) flag_last
			FROM bronze.crm_cust_info
			WHERE cst_id IS NOT NULL
		)t
		-- Keep only the latest record for each customer ID.
		WHERE flag_last = 1;

		-- Record the completion time of customer data loading.
		SET @end_time = GETDATE();
		PRINT '>>Load Duration: ' + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR) + ' seconds'
		PRINT '--------------------------------------------------------'
		-------------------------------------------------------------------------------------------------------
		-- Record the start time of product data loading.
		SET @start_time = GETDATE();
		PRINT '>>Truncating Table: silver.crm_prd_info'
		TRUNCATE TABLE silver.crm_prd_info
		PRINT '>>Inserting Data Into: silver.crm_prd_info'

		-- Insert cleaned customer information into the Silver Layer.
		INSERT INTO silver.crm_prd_info(
			  prd_id,
			  cat_id,
			  prd_key,
			  prd_nm,
			  prd_cost,
			  prd_line,
			  prd_start_dt,
			  prd_end_dt
		)

		SELECT 
			prd_id,
			REPLACE(SUBSTRING(prd_key, 1, 5), '-', '_') AS cat_id,
			SUBSTRING(prd_key, 7, LEN(prd_key)) AS prd_key,
			prd_nm,
			ISNULL(prd_cost, 0) AS prd_cost,
			CASE UPPER(TRIM(prd_line))
				WHEN 'M' THEN 'Mountain'
				WHEN 'R' THEN 'Road'
				WHEN 'S' THEN 'Other Sales'
				WHEN 'T' THEN 'Touring'
				ELSE 'N/A'
			END AS prd_line,
			CAST(prd_start_dt AS DATE) AS prd_start_dt,
			CAST(LEAD(prd_start_dt) OVER(PARTITION BY prd_key ORDER BY prd_start_dt)-1 AS DATE) AS prd_end_dt
		FROM bronze.crm_prd_info

		SET @end_time = GETDATE();
		PRINT '>>Load Duration: ' + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR) + ' seconds'
		PRINT '--------------------------------------------------------'
		--------------------------------------------------------------------------------------------------------------
		SET @start_time = GETDATE();
		PRINT '>>Truncating Table: silver.crm_sales_details'
		TRUNCATE TABLE silver.crm_sales_details
		PRINT '>>Inserting Data Into: silver.crm_sales_details'

		-- Insert cleaned customer information into the Silver Layer.
		INSERT INTO silver.crm_sales_details(
			sls_ord_num,
			sls_prd_key,
			sls_cust_id,
			sls_order_dt,
			sls_ship_dt,
			sls_due_dt,
			sls_sales,
			sls_quantity,
			sls_price
		)

		SELECT 
			sls_ord_num,
			sls_prd_key,
			sls_cust_id,

			CASE WHEN sls_order_dt < 0 OR LEN(sls_order_dt) != 8 THEN NULL
				 ELSE CAST(CAST(sls_order_dt AS VARCHAR) AS DATE)
			END sls_order_dt,

			CASE WHEN sls_ship_dt < 0 OR LEN(sls_ship_dt) != 8 THEN NULL
				 ELSE CAST(CAST(sls_ship_dt AS VARCHAR) AS DATE)
			END sls_ship_dt,

			CASE WHEN sls_due_dt < 0 OR LEN(sls_due_dt) != 8 THEN NULL
				 ELSE CAST(CAST(sls_due_dt AS VARCHAR) AS DATE)
			END sls_due_dt,

			CASE WHEN sls_sales IS NULL OR sls_sales <= 0 OR sls_sales != sls_quantity * sls_price  
					THEN sls_quantity * ABS(sls_price)
				 ELSE sls_sales
			END AS sls_sales,

			sls_quantity,

			CASE WHEN sls_price IS NULL OR sls_price <= 0
					THEN sls_sales/NULLIF(sls_quantity, 0)
				ELSE sls_price
			END AS sls_price
		FROM bronze.crm_sales_details

		SET @end_time = GETDATE();
		PRINT '>>Load Duration: ' + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR) + ' seconds'
		PRINT '--------------------------------------------------------'
		----------------------------------------------------------------------------------------------------------
		PRINT '--------------------------------------------------------'
		PRINT 'Laoding ERP Tables'
		PRINT '--------------------------------------------------------' 

		-- Record the start time of ERP customer loading.
		SET @start_time = GETDATE();
		PRINT '>>Truncating Table: silver.erp_cust_az12'
		-- Remove previous ERP customer records.
		TRUNCATE TABLE silver.erp_cust_az12
		PRINT '>>Inserting Data Into: silver.erp_cust_az12'

		-- Insert cleaned customer information into the Silver Layer.
		INSERT INTO silver.erp_cust_az12(
			cid,
			bdate,
			gen
		)

		SELECT
			CASE WHEN cid LIKE 'NAS%' THEN SUBSTRING(cid, 4, LEN(cid))
				 ELSE cid
			END AS cid,

			CASE WHEN bdate >= GETDATE() THEN NULL
				 ELSE bdate
			END AS bdate,
			CASE 
				WHEN UPPER(TRIM(gen)) IN('M', 'MALE') THEN 'Male'
				WHEN UPPER(TRIM(gen)) IN('F', 'FEMALE') THEN 'Female'
				ELSE 'N/A'
			END AS gen
		FROM bronze.erp_cust_az12

		SET @end_time = GETDATE();
		PRINT '>>Load Duration: ' + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR) + ' seconds'
		PRINT '--------------------------------------------------------'
		----------------------------------------------------------------------------------------------------------
		SET @start_time = GETDATE();
		PRINT '>>Truncating Table: silver.erp_loc_a101'
		TRUNCATE TABLE silver.erp_loc_a101
		PRINT '>>Inserting Data Into: silver.erp_loc_a101'

		-- Insert cleaned customer information into the Silver Layer.
		INSERT INTO silver.erp_loc_a101(
			cid,
			cntry
		)
		SELECT DISTINCT
			REPLACE(cid, '-', '') AS cid,
			CASE WHEN TRIM(cntry) = 'DE' THEN 'Germany'
				 WHEN TRIM(cntry) IN('USA', 'US') THEN 'United States'
				 WHEN TRIM(cntry) = '' OR cntry IS NULL THEN 'N/A'
				 ELSE cntry 
			END AS cntry
		FROM bronze.erp_loc_a101

		SET @end_time = GETDATE();
		PRINT '>>Load Duration: ' + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR) + ' seconds'
		PRINT '--------------------------------------------------------'
		----------------------------------------------------------------------------------------------------------
		SET @start_time = GETDATE();
		PRINT '>>Truncating Table: silver.erp_px_cat_g1v2'
		TRUNCATE TABLE silver.erp_px_cat_g1v2
		PRINT '>>Inserting Data Into: silver.erp_px_cat_g1v2'

		-- Insert cleaned customer information into the Silver Layer.
		INSERT INTO silver.erp_px_cat_g1v2(
			id,
			cat,
			subcat,
			maintenance
		)

		SELECT 
			id,
			cat,
			subcat,
			maintenance
		FROM bronze.erp_px_cat_g1v2

		SET @end_time = GETDATE();
		PRINT '>>Load Duration: ' + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR) + ' seconds'
		PRINT '--------------------------------------------------------'

		SET @batch_end_time = GETDATE()
		PRINT '========================'
		PRINT 'LOADING SILVER LAYER IS COMPLETED'
		PRINT ' -Total Load Duration: ' + CAST(DATEDIFF(SECOND, @batch_start_time, @batch_end_time) AS NVARCHAR) + ' seconds'
		PRINT '========================'
	END TRY
	BEGIN CATCH
		PRINT '==================================================='
		PRINT 'ERROR OCCURED DURING LOADING SILVER LAYER'
		PRINT 'Error Occured:' + ERROR_MESSAGE()
		PRINT 'Error Occured:' + CAST(ERROR_NUMBER() AS VARCHAR)
		PRINT 'Error Occured:' + CAST(ERROR_STATE() AS VARCHAR)
		PRINT '==================================================='
	END CATCH	
END
