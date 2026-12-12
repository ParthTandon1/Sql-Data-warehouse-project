CREATE OR ALTER PROCEDURE bronze.load_bronze AS BEGIN

TRUNCATE TABLE bronze.crm_cus_info;
BULK INSERT bronze.crm_cus_info
FROM
'C:\Users\PARTH\Downloads\sql-data-warehouse-project\datasets\source_crm\cust_info.csv'
WITH (
FIRSTROW = 2,
FIELDTERMINATOR = ',',
TABLOCK);

BULK INSERT bronze.crm_prd_info
FROM
'C:\Users\PARTH\Downloads\sql-data-warehouse-project\datasets\source_crm\prd_info.csv'
WITH (
FIRSTROW = 2,
FIELDTERMINATOR = ',',
TABLOCK);

BULK INSERT bronze.crm_sales_details
FROM
'C:\Users\PARTH\Downloads\sql-data-warehouse-project\datasets\source_crm\sales_details.csv'
WITH (
FIRSTROW = 2,
FIELDTERMINATOR = ',',
TABLOCK);

TRUNCATE TABLE bronze.erp_cust_az12
BULK INSERT bronze.erp_cust_az12
FROM
'C:\Users\PARTH\Downloads\sql-data-warehouse-project\datasets\source_erp\CUST_AZ12.csv'
WITH (
FIRSTROW = 2,
FIELDTERMINATOR = ',',
TABLOCK);

TRUNCATE TABLE bronze.erp_loc_a101;
BULK INSERT bronze.erp_loc_a101
FROM
'C:\Users\PARTH\Downloads\sql-data-warehouse-project\datasets\source_erp\LOC_A101.csv'
WITH (
FIRSTROW = 2,
FIELDTERMINATOR = ',',
TABLOCK);

BULK INSERT bronze.erp_px_cat_g1v2
FROM
'C:\Users\PARTH\Downloads\sql-data-warehouse-project\datasets\source_erp\PX_CAT_G1V2.csv'
WITH (
FIRSTROW = 2,
FIELDTERMINATOR = ',',
TABLOCK);

END

DROP PROCEDURE bronze.load_bronzw


