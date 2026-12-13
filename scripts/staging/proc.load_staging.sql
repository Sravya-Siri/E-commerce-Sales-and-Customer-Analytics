/*
===============================================================================
Stored Procedure: Load Staging Layer (Source -> Staging)
===============================================================================
Script Purpose:
    This stored procedure loads data into the 'Staging' schema from external CSV files. 
    It performs the following actions:
    - Truncates the staging tables before loading data.
    - Uses the `BULK INSERT` command to load data from csv Files to staging tables.

Parameters:
    None. 
	  This stored procedure does not accept any parameters or return any values.

Usage Example:
    EXEC staging.load_staging;
===============================================================================
*/
CREATE OR ALTER PROCEDURE staging.load_staging AS
BEGIN
	DECLARE @start_time DATETIME, @end_time DATETIME, @batch_start_time DATETIME, @batch_end_time DATETIME; 
	BEGIN TRY
		SET @batch_start_time = GETDATE();
		PRINT '================================================';
		PRINT 'Loading staging Layer';
		PRINT '================================================';

		SET @start_time = GETDATE();
		PRINT '>> Truncating Table: staging.customers';
		TRUNCATE TABLE staging.customers;
		PRINT '>> Inserting Data Into: staging.customers';
		BULK INSERT staging.customers
		FROM 'C:\Users\Sravya\Downloads\SQL\Ecommerce_Analytics_Dataset\Datasets\customers.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			ROWTERMINATOR = '0x0a',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
		PRINT '>> -------------';
		
		SET @start_time = GETDATE();
		PRINT '>> Truncating Table: staging.products';
		TRUNCATE TABLE staging.products;

		PRINT '>> Inserting Data Into: staging.products';
		BULK INSERT staging.products
		FROM 'C:\Users\Sravya\Downloads\SQL\Ecommerce_Analytics_Dataset\Datasets\products.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			ROWTERMINATOR = '0x0a',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
		PRINT '>> -------------';

        SET @start_time = GETDATE();
		PRINT '>> Truncating Table: staging.orders';
		TRUNCATE TABLE staging.orders;
		PRINT '>> Inserting Data Into: staging.orders';
		BULK INSERT staging.orders
		FROM 'C:\Users\Sravya\Downloads\SQL\Ecommerce_Analytics_Dataset\Datasets\orders.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			ROWTERMINATOR = '0x0a',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
		PRINT '>> -------------';

		SET @start_time = GETDATE();
		PRINT '>> Truncating Table: staging.order_items';
		TRUNCATE TABLE staging.order_items;
		PRINT '>> Inserting Data Into: staging.order_items';
		BULK INSERT staging.order_items
		FROM 'C:\Users\Sravya\Downloads\SQL\Ecommerce_Analytics_Dataset\Datasets\order_items.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			ROWTERMINATOR = '0x0a',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
		PRINT '>> -------------';

		SET @start_time = GETDATE();
		PRINT '>> Truncating Table: staging.payments';
		TRUNCATE TABLE staging.payments;
		PRINT '>> Inserting Data Into: staging.payments';
		BULK INSERT staging.payments
		FROM 'C:\Users\Sravya\Downloads\SQL\Ecommerce_Analytics_Dataset\Datasets\payments.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			ROWTERMINATOR = '0x0a',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
		PRINT '>> -------------';

		SET @batch_end_time = GETDATE();
		PRINT '=========================================='
		PRINT 'Loading Staging Layer is Completed';
        PRINT '   - Total Load Duration: ' + CAST(DATEDIFF(SECOND, @batch_start_time, @batch_end_time) AS NVARCHAR) + ' seconds';
		PRINT '=========================================='
	END TRY
	BEGIN CATCH
		PRINT '=========================================='
		PRINT 'ERROR OCCURED DURING LOADING STAGING LAYER'
		PRINT 'Error Message' + ERROR_MESSAGE();
		PRINT 'Error Message' + CAST (ERROR_NUMBER() AS NVARCHAR);
		PRINT 'Error Message' + CAST (ERROR_STATE() AS NVARCHAR);
		PRINT '=========================================='
	END CATCH
END

