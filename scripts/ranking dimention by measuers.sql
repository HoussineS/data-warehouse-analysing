--Ranking diemtion by mesuers

-- which 5 products generate the hightes revenue

select TOP(5) p.product_name,sum(s.sales_amount) as total_revenue$ from gold.fact_sales s
left join gold.dim_products p on s.product_key = p.product_key
group by  p.product_key,p.product_name
Order by total_revenue$ desc
--Top 5 products by revenue
--product_name				total_revenue$
--Mountain-200 Black- 46		1371159
--Mountain-200 Black- 42		1363128
--Mountain-200 Silver- 38		1339394
--Mountain-200 Silver- 46		1301029
--Mountain-200 Black- 38		1294854

--worst 5 perfermance products
select TOP(5) p.product_name,sum(s.sales_amount) as total_revenue$ from gold.fact_sales s
join gold.dim_products p on s.product_key = p.product_key 
group by  p.product_key,p.product_name
Order by total_revenue$ asc
--Worst 5 products perfermance
--product_name			total_revenue$
--Racing Socks- L			2430
--Racing Socks- M			2682
--Patch Kit/8 Patches		6382
--Bike Wash - Dissolver		7272
--Touring Tire Tube			7440

--TOP 3 category by reneue
select TOP(3) p.category_name,sum(s.sales_amount) as total_revenue$ from gold.fact_sales s
join gold.dim_products p on s.product_key = p.product_key 
group by  p.category_name
Order by total_revenue$ desc

--category_name	total_revenue$
--Bikes			28313977
--Accessories	700187
--Clothing		339716
--There is only three category by name

--Top 3 subcategory revenue
select TOP(3) p.sub_category,sum(s.sales_amount) as total_revenue$ from gold.fact_sales s
join gold.dim_products p on s.product_key = p.product_key 
group by  p.sub_category
Order by total_revenue$ desc
--sub_category	total_revenue$
--Road Bikes		14519438
--Mountain Bikes	9949959
--Touring Bikes		3844580
-- That's logic because the most perfermance category is Bikes so the all three Subcategory was from Bikes


--Now let's see the customers
--TOP 5 customers by revenue
select TOP 5 c.first_name ,c.last_name, sum(s.sales_amount) as total_revnue$ from gold.fact_sales s
left join gold.dim_customers c on s.customer_key = c.customer_key
group by c.first_name,c.last_name
order by total_revnue$ desc

--first_name	last_name	total_revnue$
--Jordan			Turner		15998
--Willie			Xu			13489
--Nichole			Nara		13294
--Kaitlyn			Henderson	13294
--Margaret			He			13268

--Tail 3 customers with lowest orders numbers

select TOP 3 c.first_name ,c.last_name, COUNT(distinct s.order_number) as total_orders from gold.fact_sales s
left join gold.dim_customers c on s.customer_key = c.customer_key
group by c.customer_key,c.first_name,c.last_name
order by total_orders 
--first_name	last_name	total_orders
--Chloe				Young	    1
--Wyatt				Hill		1
--Jordan			King		1


