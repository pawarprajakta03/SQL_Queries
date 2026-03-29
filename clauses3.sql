 USE hefshinedb;
 -- 6.	Find the total number of products available in each Category.
 
select Category, count(*) as total_products
from Product
group by Category;


-- 7.	Calculate the average price of products grouped by Manufacturer.

select Manufacturer , avg(price) as avg_price
from Product
group by Manufacturer;

-- 8.	Show the sum of QuantityInStock for each Category.

select Category, sum( QuantityInStock) as total_stock
from product
group by Category;

insert into Product value (16,"Shooes","Footware",270,2000,"Nike","2026-02-06"),
						(17,"Pen","Stationary",600,40,"cello",2026-02-06)

--  9.	Count how many different products each Manufacturer supplies.
-- 10.	Find the maximum price product in each Category.

select Category, max(price) as max_price
from product
group by Category;



-- HAVING Clause
select * from product;
-- 16.	Show the categories having an average price greater than 5000.
select Category, avg(Price) as avg_price
from Product
group by Category
having avg(Price)>5000;


-- 17.	Display categories where the total stock quantity exceeds 200.

select Category, sum(QuantityInstock) as total_stock
from Product
group by Category
having total_stock>200;

-- 18.	Find manufacturers where the average product price is below 2000.

select  Manufacturer avg(Price) as avg_price
from Product
group by Manufacturer
having avg(Price)>2000;

-- 19.	Show categories that contain at least 3 different products.
-- select Category 
 
 --------------------------------------
 
 



