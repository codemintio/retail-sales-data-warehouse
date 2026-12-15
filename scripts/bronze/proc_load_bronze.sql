/*
===============================================================================
Stored Procedure: Load Bronze Layer
===============================================================================
Script Purpose:
    This stored procedure loads data from CRM and ERP source CSV files into
    the Bronze Layer tables.

    It performs the following operations:
    - Truncates existing data from Bronze tables before loading.
    - Loads raw data from CSV files using BULK INSERT.
    - Tracks the loading duration for each table.
    - Tracks the total loading duration of the Bronze Layer.
    - Handles errors using TRY...CATCH and displays error information.

Tables Loaded:
    - bronze.crm_cust_info
    - bronze.crm_prd_info
    - bronze.crm_sales_details
    - bronze.erp_cust_az12
    - bronze.erp_loc_a101
    - bronze.erp_px_cat_g1v2

Usage Example:
    EXEC bronze.load_bronze;

Important Note:
    This procedure truncates existing data before loading new data.
    Make sure the source CSV files are available at the specified paths
    before executing the procedure.

===============================================================================
*/

EXEC bronze.load_bronze;

CREATE OR ALTER PROCEDURE bronze.load_bronze AS 
BEGIN
	DECLARE @start_time DATETIME, @end_time DATETIME, @batch_start_time DATETIME, @batch_end_time DATETIME; 
	BEGIN TRY
		SET @batch_start_time = GETDATE()
		PRINT '========================================================'
		PRINT 'Laoding Bronze Layer'
		PRINT '========================================================'

		PRINT '--------------------------------------------------------'
		PRINT 'Laoding CRM Tables'
		PRINT '--------------------------------------------------------'

		SET @start_time = GETDATE();
		PRINT '>>Truncating Table:bronze.crm_cust_info'
		TRUNCATE TABLE bronze.crm_cust_info
		PRINT '>>Inserting Data Into:bronze.crm_cust_info'
		BULK INSERT bronze.crm_cust_info
		FROM 'D:\Data Analyst 2027\SQL\sql-data-warehouse-project\datasets\source_crm\cust_info.csv'
		WITH(
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		)
		SET @end_time = GETDATE();
		PRINT '>>Load Duration:' + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR) + ' seconds';
		PRINT '>>--------------'

		SET @start_time = GETDATE();
		PRINT '>>Truncating Table:bronze.crm_prd_info'
		TRUNCATE TABLE bronze.crm_prd_info
		PRINT '>>Inserting Data Into:bronze.crm_prd_info'
		BULK INSERT bronze.crm_prd_info
		FROM 'D:\Data Analyst 2027\SQL\sql-data-warehouse-project\datasets\source_crm\prd_info.csv'
		WITH(
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		)
		SET @end_time = GETDATE();
		PRINT '>>Load Duration:' + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR) + ' seconds';
		PRINT '>>--------------'

		SET @start_time = GETDATE();
		PRINT '>>Truncating Table:bronze.crm_sales_details'
		TRUNCATE TABLE bronze.crm_sales_details
		PRINT '>>Inserting Data Into:bronze.crm_sales_details'
		BULK INSERT bronze.crm_sales_details
		FROM 'D:\Data Analyst 2027\SQL\sql-data-warehouse-project\datasets\source_crm\sales_details.csv'
		WITH(
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		)
		SET @end_time = GETDATE();
		PRINT '>>Load Duration:' + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR) + ' seconds';
		PRINT '>>--------------'


		PRINT '--------------------------------------------------------'
		PRINT 'Laoding ERP Tables'
		PRINT '--------------------------------------------------------'

		SET @start_time = GETDATE();
		PRINT '>>Truncating Table:bronze.erp_cust_az12'
		TRUNCATE TABLE bronze.erp_cust_az12
		PRINT '>>Inserting Data Into:bronze.erp_cust_az12'
		BULK INSERT bronze.erp_cust_az12
		FROM 'D:\Data Analyst 2027\SQL\sql-data-warehouse-project\datasets\source_erp\CUST_AZ12.csv'
		WITH(
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		)
		SET @end_time = GETDATE();
		PRINT '>>Load Duration:' + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR) + ' seconds';
		PRINT '>>--------------'

		SET @start_time = GETDATE();
		PRINT '>>Truncating Table:bronze.erp_loc_a101'
		TRUNCATE TABLE bronze.erp_loc_a101
		PRINT '>>Inserting Data Into:bronze.erp_loc_a101'
		BULK INSERT bronze.erp_loc_a101
		FROM 'D:\Data Analyst 2027\SQL\sql-data-warehouse-project\datasets\source_erp\LOC_A101.csv'
		WITH(
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		)
		SET @end_time = GETDATE();
		PRINT '>>Load Duration:' + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR) + ' seconds';
		PRINT '>>--------------'

		SET @start_time = GETDATE();
		PRINT '>>Truncating Table:bronze.erp_px_cat_g1v2'
		TRUNCATE TABLE bronze.erp_px_cat_g1v2
		PRINT '>>Inserting Data Into:bronze.erp_px_cat_g1v2'
		BULK INSERT bronze.erp_px_cat_g1v2
		FROM 'D:\Data Analyst 2027\SQL\sql-data-warehouse-project\datasets\source_erp\PX_CAT_G1V2.csv'
		WITH(
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		)
		SET @end_time = GETDATE();
		PRINT '>>Load Duration:' + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR) + ' seconds';
		PRINT '>>--------------'

		SET @batch_end_time = GETDATE();
		PRINT '========================'
		PRINT 'LOADING BRONZE LAYER IS COMPLETED'
		PRINT '   -Total Load Duration:' + CAST(DATEDIFF(SECOND, @batch_start_time, @batch_end_time) AS NVARCHAR) + ' seconds'
		PRINT '========================'
	END TRY
	BEGIN CATCH 
		PRINT '==================================================='
		PRINT 'ERROR OCCURED DURIUNG LOADING BRONZE LAYER'
		PRINT 'Error Message' + ERROR_MESSAGE();
		PRINT 'Error Message' + CAST(ERROR_NUMBER() AS NVARCHAR);
		PRINT 'Error Message' + CAST(ERROR_STATE() AS NVARCHAR);
		PRINT '==================================================='
	END CATCH
END;
