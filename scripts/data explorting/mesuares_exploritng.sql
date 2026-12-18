
-- find the total of sales
select SUM(sales_amount) as total_sales from gold.fact_sales
-- the total value of sales is 29353880$ ~3B$

-- fund how many item are sold it
select SUM(QUANTITY) as TOTAL_ITEM from gold.fact_sales
-- THE TOTAL QUANTITY SOLDEIT IS 60419 ITEM

--Find the avrage selling price
select AVG(price) as total_sales from gold.fact_sales
-- The avrage proce is 486$

--Find the totla number of orders
select count(DISTINCT order_number) as total_number_of_order from gold.fact_sales
--We have 27658 ordes

--Find the total number of product that use in sales
select count(distinct product_key) from gold.fact_sales
-- THOES sales value are come from 130 products
--The total products
select count(distinct product_key) from gold.dim_products
--We have 295 products

--how many product does not have any sales
select count(*) from gold.fact_sales s
right join gold.dim_products p on s.product_key = p.product_key
where s.product_key is null;
-- there is 165 product that does not have order

--How many customers
select count(distinct customer_key) from gold.dim_customers;
--the total numbers of customers is 18484
--How many customers
select count(distinct customer_key) from gold.fact_sales
--We have 18483 customers that placed a order

-- -> so that mean therre is on custome who don't make an order
select c.* from gold.dim_customers c
left join gold.fact_sales s
on c.customer_key = s.customer_key
where s.customer_key is null;
--This join has verfiey our numberr the user number AW00016864 has not place an order
--customer_key	customer_id	customer_number	first_name	last_name	gender	materila_status	birthdate	country			create_date
--		5865		16864		AW00016864		Grace	  Ramirez	 Female	     Single		1966-11-03	United States	 2026-01-04

-- MAKE THEN IN ONE REPORT
select 'Total Sales' as measure_name, SUM(sales_amount) as measure_value from gold.fact_sales
UNION ALL
select 'Tolal Quantity' as measure_name ,SUM(QUANTITY) as measure_value from gold.fact_sales
UNION ALL
select 'Avrage Price' as measure_name , AVG(price) as measure_value from gold.fact_sales
UNION ALL
select 'Total Orders' as measure_name ,count(DISTINCT order_number) as measure_value from gold.fact_sales
UNION ALL
select 'Total Product have Order' as measure_name ,count(distinct product_key) as measure_value from gold.fact_sales
UNION ALL
select 'Total Products' as measure_name , count(distinct product_key) as measure_value from gold.dim_products
UNION ALL
select 'Total Customer who place an order' as measure_name , count(distinct customer_key)as measure_value from gold.fact_sales
UNION ALL
select 'Total Customer who dont place an order' as measure_name ,Count(c.customer_key) as measure_value from gold.dim_customers c left join gold.fact_sales s on c.customer_key = s.customer_key
where s.customer_key is null;


--measure_name							measure_value
--Total Sales							    29353880
--Tolal Quantity							60419
--Avrage Price								486
--Total Orders								27658
--Total Product have Order					130
--Total Products							295
--Total Customer who place an order			18483
--Total Customer who dont place an order	1