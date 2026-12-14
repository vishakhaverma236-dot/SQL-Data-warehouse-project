/*
===============================================================================
Stored Procedure: Load Bronze Layer Tables
===============================================================================
Purpose:
    This script loads raw data into Bronze Layer tables from external CSV files
    using a stored procedure.

Description:
    Existing data is truncated before loading fresh data using BULK INSERT.
    This ensures the Bronze Layer contains the latest raw data from source
    systems without applying any transformations.

Notes:
    - Uses TRUNCATE to remove existing table data.
    - Uses BULK INSERT to load data from external CSV files.
    
===============================================================================
*/

create or alter procedure bronze.load_bronze as
begin
	declare @start_time datetime, @end_time datetime
	begin try
		print '==============================================================='
		print 'Loading bronze layer '
		print '==============================================================='

		print '---------------------------------------------------------------'
		print 'loading crm tables'
		print '---------------------------------------------------------------'

		set @start_time=GETDATE();
		truncate table bronze.crm_cust_info
		bulk insert bronze.crm_cust_info
		from 'C:\Users\HP\OneDrive\Documents\SQL Server Management Studio 22\datasets\source_crm\cust_info.csv'
		with (
		firstrow=2,
		fieldterminator=',',
		tablock);

		truncate table bronze.crm_prd_info
		bulk insert bronze.crm_prd_info
		from 'C:\Users\HP\OneDrive\Documents\SQL Server Management Studio 22\datasets\source_crm\prd_info.csv'
		with (
		firstrow=2,
		fieldterminator=',',
		tablock);

		truncate table bronze.crm_sales_details
		bulk insert bronze.crm_sales_details
		from 'C:\Users\HP\OneDrive\Documents\SQL Server Management Studio 22\datasets\source_crm\sales_details.csv'
		with (
		firstrow=2,
		fieldterminator=',',
		tablock);

		
		set @end_time=GETDATE();
		print ' >> Load duration :' + cast(datediff(second,@start_time,@end_time) as  nvarchar) +'seconds'
		print '---------------------------------------------------------------'

	
		print '---------------------------------------------------------------'
		print 'loading erp tables'
		print '---------------------------------------------------------------'
		
		set @start_time=GETDATE();
		truncate table bronze.erp_cust_az12
		bulk insert bronze.erp_cust_az12
		from 'C:\Users\HP\OneDrive\Documents\SQL Server Management Studio 22\datasets\source_erp\cust_az12.csv'
		with (
		firstrow=2,
		fieldterminator=',',
		tablock);

		truncate table bronze.erp_loc_a101
		bulk insert bronze.erp_loc_a101
		from 'C:\Users\HP\OneDrive\Documents\SQL Server Management Studio 22\datasets\source_erp\loc_a101.csv'
		with (
		firstrow=2,
		fieldterminator=',',
		tablock);

		truncate table bronze.erp_px_cat_g1v2
		bulk insert bronze.erp_px_cat_g1v2
		from 'C:\Users\HP\OneDrive\Documents\SQL Server Management Studio 22\datasets\source_erp\px_cat_g1v2.csv'
		with (
		firstrow=2,
		fieldterminator=',',
		tablock);
		
		set @end_time=GETDATE();
		print ' >> Load duration :' + cast(datediff(second,@start_time,@end_time) as  nvarchar) +'seconds'
		print '---------------------------------------------------------------'

	end try
	begin catch
		print'================================================================'
		print 'Error Occured during loading Bronze Layer'
		print 'Error message' +error_message();
		print 'Error message' + cast(error_number() as nvarchar);
		print 'Error message' + cast(error_state() as nvarchar);
		print'================================================================'
	end catch
end

