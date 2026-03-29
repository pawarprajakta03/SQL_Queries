use hefshinedb;
select * from product;


-- 1.	Insert a new product: "Electric Kettle" in category "Appliances" with 30 units, price ₹999.00, manufactured by "Prestige".
  INSERT INTO product(ProductID,ProductName, Category, QuantityInStock,Price, manufacturer)
   VALUES
   (29,'Electric Kettle', 'Appliances', 30, 999.00, 'Prestige');
   
   -- 2.	Add a product: "Yoga Mat" under "Fitness" category with stock 50, price ₹599.00, and manufacturer "Decathlon".
   
    INSERT INTO product(ProductID,ProductName, Category, QuantityInStock,Price, manufacturer)
VALUES
(17,'Yoga Mat', 'Fitness', 50, 599.00, 'Decathlon');

   
-- 3.	Add a new clothing item "Jacket", category "Clothing", stock 45, price ₹2499.00, manufacturer "Woodland".
 INSERT INTO product(ProductID,ProductName, Category, QuantityInStock,Price, manufacturer)
VALUES 
(18,'Jacket', 'Clothing', 45, 2499.00, 'Woodland');

-- 4.	Insert a product without specifying the CreatedDate, and observe the default value behavior.

INSERT INTO product(ProductID,ProductName, Category, QuantityInStock,Price, manufacturer)
VALUES 
(19,'Mobile',"Electronics",50,50000,"Realmi"); 


-- 5.	Try inserting a product with a duplicate ProductID. What happens?
INSERT INTO product
(ProductID,ProductName, Category, QuantityInStock,Price, manufacturer)
VALUES
(1, 'Smart Watch', 'Electronics', 20, 4999.00, 'Noise');

-- 6.	Insert a product with NULL as Category for a generic item called "Multi-Purpose Cleaner".

INSERT INTO product
(ProductID,ProductName, Category, QuantityInStock,Price, manufacturer)
VALUES
(20,'Multi-Purpose Cleaner', NULL, 60, 199.00, 'Generic');


-- 7.	Insert a record with a negative QuantityInStock. What does SQL do?
INSERT INTO product
(ProductID,ProductName, Category, QuantityInStock,Price, manufacturer)
VALUES
(21,'Test Item', 'Testing', -10, 100.00, 'DemoBrand');


-- 8.	Add a new product “Wireless Charger” with NULL in Manufacturer, is it allowed?
INSERT INTO product
(ProductID,ProductName, Category, QuantityInStock,Price, manufacturer)
VALUES
(22,'Wireless Charger', 'Electronics', 25, 1299.00, NULL);

-- 9.	Insert multiple new products in a single INSERT statement.
INSERT INTO product
(ProductID,ProductName, Category, QuantityInStock,Price, manufacturer)
VALUES
(23,'Bluetooth Speaker', 'Electronics', 40, 1999.00, 'JBL'),
(24,'Office Chair', 'Furniture', 15, 7499.00, 'IKEA'),
(25,'Running Shoes', 'Footwear', 60, 2999.00, 'Nike'),
(26,'Desk Lamp', 'Home Decor', 25, 899.00, 'Philips');

----------------------------------
-- update

update product
set QuantityInStock=QuantityInStock +50
where ProductName ="Bluetooth Speaker";

update product
set Price=17999.00
where ProductName="Smartphone";

update product
set QuantityInStock=QuantityInStock +50
where ProductName="LED Bulb pack";

update product
set manufacturer="Zare"
where category="clothing";

update product
set Price =Price-(Price*10/100)
where Category ="Electronics";

update product
set Price=Price-500
where Price >10000;

-----------------
--- delete

delete from product
where ProductName="Jeans";

delete from product
where ProductID=13;

-- delete  product
-- where product<20;

-- add

alter table students
add column city varchar(50) default "pune";

add column city varchar(50) default "mumbai";

-- modify
alter table students
modify column rollno int unique;

alter table students
modify column 

-- delete 
alter table students
drop column city;

alter table students
rename column name to std_name;

--  limit
select * from product limit 6;
select * from product limit 5 offset 10;

----- orederd by clause


