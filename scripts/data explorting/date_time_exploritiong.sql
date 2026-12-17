-- explore date and time range

select  year(MIN(birthdate))  as earliest_birth_year  ,year (MAX(birthdate)) as recent_birth_year ,
		DATEDIFF(YEAR,MIN(birthdate),getdate()) as oldest_customer,
		DATEDIFF(YEAR,MAX(birthdate),getdate()) as youngest_custome,
	    DATEPART(YEAR,MIN(create_date)) as earliest_creation_date , DATEPART(YEAR,MAX(create_date)) as lasted_creation_date
from gold.dim_customers
-- This what i got
--earliest_birth_year	recent_birth_year	oldest_customer	youngest_custome	earliest_creation_date	lasted_creation_date
--		1916					1986			110					40						2025				2026
-- so we are working on the product of the last year


select year(MIN(product_start_date)) as first_date_of_product_creation  ,
	   year(MAX(product_start_date)) as lasted_date_of_product_creation,
	   DATEDIFF(YEAR,MIN(product_start_date),MAX(product_start_date)) as how_many_years_of_creation
from gold.dim_products

--first_date_of_product_creation	lasted_date_of_product_creation	how_many_years_of_creation
--				2003							2013						10

-- orders
select  MIN(order_date) as first_order,
		MAX(order_date) as lastest_order ,
		DATEDIFF(YEAR,MIN(order_date),MAX(order_date)) as years_od_orders
FROM gold.fact_sales
--after change ⚠️!!!
-- now this alogic result
--first_order	lastest_order	years_od_orders
--2010-12-29	  2014-01-28				4

-- before change!!!!!
-- WE GOT A ERROR FOM THE GOLDEN LAYER BAD CLEANING MEAN THAT BECAUSE THEERE IS A UNLOGIC DATE
--										5489-01-01  
-- SO CHCKING HOW MANY UNLOGIC DATE 
--select * from gold.fact_sales where YEAR(order_date) > 2026
-- GOOD WE GOT ONLY ONE
--order_date
--5489-01-01
-- this the order number SO69215
-- ⚠️⚠️⚠️
-- delete from gold.fact_sales where order_number ='SO69215';