use hefshinedb;
select * from product;
create table product(
productID int primary key,
productName varchar(100) not null,
category varchar(50),
QauntityInstock int,
price decimal(10,2),
manufacturer varchar(100),
createDate date default "2026-02-04"
);

insert into product(productID ,productName,category,QauntityInstock,price,manufacturer)
values(1,"Wireless Mouse","Electronics",150,599.99,"Logitech"),
      (2,"Bluetooth Speaker","Electronibs",80,1299.50,"Sony"),
      (3,"Running Shoes","Footwear",60,3499.00,"Nice"),
      (4,"T-shirt","Clothing",200,499.00,"Puma"),
      (5,"Washing Machine","Appliances",20,23999.99,"Samsung"),
      (6,"Smartphone","Electronics",100,18999.00,"Realme"),
      (7,"Backpack","Accessories",75,1199.00,"Wildcraft"),
      (8,"LED Bulb Pack","Home Essentials",300,299.00,"Philips"),
      (9,"Keyboard","Electronics",95,999.00,"HP"),
      (10,"Water Bottle","Kitchenwear",180,249.00,"Milton"),
      (11,"Wrist watch","Accessories",40,2099.00,"Fastrack"),
      (12,"Laptop Stand","Office Supplies",50,1499.00,"AmazonBasics"),
      (13,"Hair Dryer","Personal Care",25,1799.00,"Panasonic"),
      (14,"Microwave Oven","Appliances",15,10999.00,"IFB"),
      (15,"Jeans","clothing",90,1599.00,"Levies");

SELECT * FROM product;
---- WHERE Clause
---- 1.Find all products in the Electronics category.
SELECT * FROM Product
WHERE Category = 'Electronics';


-- 2.	List all products where Price is greater than 2000.
SELECT * FROM Product
WHERE Price > 2000;


-- 3.	Show the products manufactured by Sony or Nike.
SELECT * FROM Product
WHERE Manufacturer = 'Sony' OR Manufacturer = 'Nike';


-- 4.	Retrieve products where QuantityInStock is between 50 and 100.
SELECT * FROM Product
WHERE QuantityInStock BETWEEN 50 AND 100;

-- 5.	Display all products not in the Clothing category.
SELECT * FROM Product
WHERE Category <> 'Clothing';

-- ________________________________________
-- 🔹 GROUP BY Clause
-- 6.	Find the total number of products available in each Category.
select Category, count(*) as totsl_products
from product
group by Category;
-- 7.	Calculate the average price of products grouped by Manufacturer.

select Manufacturer , avg(price) as avg_price
from product
group by manufacturer;

-- 8.	Show the sum of QuantityInStock for each Category.
select Category, sum( QuantityInStock) as total_stock
from product
group by manufacturer;



-- 9.	Count how many different products each Manufacturer supplies.
-- 10.	Find the maximum price product in each Category.
-- ________________________________________
-- 🔹 ORDER BY Clause
-- 11.	Display all products ordered by Price in descending order.
SELECT * FROM Product
ORDER BY Price DESC;

-- 12.	List products sorted by QuantityInStock in ascending order.
SELECT * FROM Product
ORDER BY  QuantityInStock  asc;

-- 13.	Show products in the Appliances category sorted by Price descending.
SELECT * FROM Product
WHERE Category = 'Appliances'
ORDER BY Price DESC;


-- 14.	Retrieve all products sorted by Category first and then by Price.
SELECT * FROM Product
ORDER BY Category ASC, Price ASC;

-- 15.	Show the top 5 cheapest products.
SELECT * FROM Product
ORDER BY Price asc
limit 5;

 --- LIMIT Clause
-- 21.	Show the top 3 most expensive products.
SELECT * FROM Product
ORDER BY Price desc
limit 3;

-- 22.	Display the first 5 products when ordered by ProductName.
SELECT *
FROM Product
ORDER BY ProductName ASC
LIMIT 5;

-- 23.	List the 2 cheapest products in the Clothing category.

SELECT *FROM Product
WHERE Category = 'Clothing'
ORDER BY Price ASC
LIMIT 2;

-- 24.	Show any 5 random products (use ORDER BY RAND() LIMIT 5).
SELECT *
FROM Product
ORDER BY RAND()
LIMIT 5;

-- 25.	Display the most expensive product in the table.

SELECT *
FROM Product
ORDER BY Price DESC
LIMIT 1;


-- ________________________________________
-- 🔹 HAVING Clause
-- 16.	Show the categories having an average price greater than 5000.
-- 17.	Display categories where the total stock quantity exceeds 200.
-- 18.	Find manufacturers where the average product price is below 2000.
-- 19.	Show categories that contain at least 3 different products.
-- 