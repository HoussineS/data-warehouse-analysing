-- dimentions explorting


select distinct gender  from gold.dim_customers;
-- we have three unique gender
--Male
--n/a  null
--Female


select distinct materila_status  from gold.dim_customers;

-- we got two 
--Married
--Single

select distinct country from gold.dim_customers;
-- we got 6 country and null
--United States
--United Kingdom
--Canada
--n/a
--Australia
--France
--Germany



select distinct category_name from gold.dim_products;
--we got 4 categorie
--Accessories
--Bikes
--Clothing
--Components
--NULL

select distinct category_name,sub_category from gold.dim_products;
--there is a 36 uniqu subcategories
--Accessories	Bike Racks
--Accessories	Bike Stands
--Accessories	Bottles and Cages
--Accessories	Cleaners
--Accessories	Fenders
--Accessories	Helmets
--Accessories	Hydration Packs
--Accessories	Lights
--Accessories	Locks
--Accessories	Panniers
--Accessories	Pumps
--Accessories	Tires and Tubes
--Bikes	Mountain Bikes
--Bikes	Road Bikes
--Bikes	Touring Bikes
--Clothing	Bib-Shorts
--Clothing	Caps
--Clothing	Gloves
--Clothing	Jerseys
--Clothing	Shorts
--Clothing	Socks
--Clothing	Tights
--Clothing	Vests
--Components	Bottom Brackets
--Components	Brakes
--Components	Chains
--Components	Cranksets
--Components	Derailleurs
--Components	Forks
--Components	Handlebars
--Components	Headsets
--Components	Mountain Frames
--Components	Road Frames
--Components	Saddles
--Components	Touring Frames
--Components	Wheels
--NULL	NULL

-- This the herarchie
-- category -> subcategory -> product name  