--- init the data create database tables 
USE master;
GO

IF DB_ID('DataWarehouse_analysing') IS NULL
BEGIN
    EXEC(N'CREATE DATABASE DataWarehouse_analysing');
    PRINT 'create database';
END
GO

-- Batch 2: create schema
USE DataWarehouse_analysing;
GO

IF SCHEMA_ID('gold') IS NULL
BEGIN
    EXEC(N'CREATE SCHEMA gold');
    PRINT 'create schema';
END
GO

-- Batch 3: create tables + load + timing
USE DataWarehouse_analysing;
GO

DECLARE @start DATETIME = GETDATE();

-- ============================================
-- dim_customers
-- ============================================
IF OBJECT_ID('gold.dim_customers','U') IS NULL
BEGIN
    SELECT * INTO gold.dim_customers
    FROM DataWarehouse.gold.dim_customers
    WHERE 1 = 0;   -- structure only
    PRINT 'dim_customers created';
END

TRUNCATE TABLE gold.dim_customers;

-- Staging table: birthdate as string so literal 'NULL' does not fail
CREATE TABLE #TempCustomers (
    customer_key       INT,
    customer_id        NVARCHAR(50),
    customer_number    NVARCHAR(50),
    first_name         NVARCHAR(100),
    last_name          NVARCHAR(100),
    gender             NVARCHAR(20),
    materila_status    NVARCHAR(20),
    birthdate          NVARCHAR(50),
    country            NVARCHAR(50),
    create_date        NVARCHAR(50)
);

BULK INSERT #TempCustomers
FROM 'C:\Users\Lenovo\Documents\datawarhouse analyse\data source\dim_customers.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 1,
    FIELDTERMINATOR = ';',
    TABLOCK,
    CODEPAGE = '65001'
);

INSERT INTO gold.dim_customers
    (customer_key, customer_id, customer_number, first_name, last_name,
     gender, materila_status, birthdate, country, create_date)
SELECT
    customer_key,
    customer_id,
    customer_number,
    first_name,
    last_name,
    gender,
    materila_status,
    CASE
        WHEN UPPER(LTRIM(RTRIM(birthdate))) = 'NULL' THEN NULL
        WHEN LTRIM(RTRIM(birthdate)) = '' THEN NULL
        ELSE CONVERT(DATE, birthdate, 23)
    END,
    country,
    create_date
FROM #TempCustomers;

DROP TABLE #TempCustomers;

PRINT 'LOAD dim_customers successfuly';

-- ============================================
-- dim_products
-- ============================================
IF OBJECT_ID('gold.dim_products','U') IS NULL
BEGIN
    SELECT * INTO gold.dim_products
    FROM DataWarehouse.gold.dim_products
    WHERE 1 = 0;
    PRINT 'dim_products created';
END

TRUNCATE TABLE gold.dim_products;

BULK INSERT gold.dim_products
FROM 'C:\Users\Lenovo\Documents\datawarhouse analyse\data source\dim_products.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 1,
    FIELDTERMINATOR = ';',
    TABLOCK,
    CODEPAGE = '65001'
);

PRINT 'LOAD dim_products successfuly';

-- ============================================
-- fact_sales
-- ============================================
IF OBJECT_ID('gold.fact_sales','U') IS NULL
BEGIN
    SELECT * INTO gold.fact_sales
    FROM DataWarehouse.gold.fact_sales
    WHERE 1 = 0;
    PRINT 'fact_sales created';
END

TRUNCATE TABLE gold.fact_sales;

-- Staging table: date columns as string so literal 'NULL' does not fail
CREATE TABLE #TempSales (
    order_number      NVARCHAR(50),
    product_key       INT,
    customer_key      INT,
    quantity          NVARCHAR(50),
    price             NVARCHAR(50),
    sales_amount      NVARCHAR(50),
    order_date        NVARCHAR(50),
    shipping_date     NVARCHAR(50),
    due_date          NVARCHAR(50)
);

BULK INSERT #TempSales
FROM 'C:\Users\Lenovo\Documents\datawarhouse analyse\data source\fact_sales.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 1,
    FIELDTERMINATOR = ';',
    TABLOCK,
    CODEPAGE = '65001'
);

INSERT INTO gold.fact_sales
    (order_number, product_key, customer_key, quantity, price,
     sales_amount, order_date, shipping_date, due_date)
SELECT
    order_number,
    product_key,
    customer_key,
    quantity,
    price,
    sales_amount,
    CASE
        WHEN UPPER(LTRIM(RTRIM(order_date))) = 'NULL' THEN NULL
        WHEN LTRIM(RTRIM(order_date)) = '' THEN NULL
        ELSE TRY_CONVERT(DATE, order_date, 23)
    END,
    CASE
        WHEN UPPER(LTRIM(RTRIM(shipping_date))) = 'NULL' THEN NULL
        WHEN LTRIM(RTRIM(shipping_date)) = '' THEN NULL
        ELSE TRY_CONVERT(DATE, shipping_date, 23)
    END,
    CASE
        WHEN UPPER(LTRIM(RTRIM(due_date))) = 'NULL' THEN NULL
        WHEN LTRIM(RTRIM(due_date)) = '' THEN NULL
        ELSE TRY_CONVERT(DATE, due_date, 23)
    END
FROM #TempSales;

DROP TABLE #TempSales;

PRINT 'LOAD fact_sales successfuly';

PRINT 'finished total executing time '
    + CAST(DATEDIFF(second, @start, GETDATE()) AS NVARCHAR(20)) + ' seconds';
GO