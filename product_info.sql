-- create database hefshinedb;
-- use hefshinedb;
-- create table employees(
-- id int primary key ,name varchar(15),salary int
-- );

-- select * from employees;

-- insert into employees value(1,"prachi",35000),
-- (2,"prajakta",40000),(3,"shravani",80000);

-- update employees
-- set name="sneha"
--  where id = 2;

-- select name,salary from employees where id=1 ;

-- drop table employees;

-- create table students(
-- id int primary key ,name varchar(15),age int, course varchar(15) , marks int check (marks>75),teacher_name varchar(15) default "ABC");
-- select * from students;
-- insert into students values(1, "prajakta",23, "python"),
-- (2, "prachi", 23,"java"),
-- (3, "shravani",24,"sql"),
-- (4, "divya",23,"java");


-- insert into students values(5, "sneha",23, "python");

-- insert into students(rollno, name, age,marks, teacher_name)
-- values(6,"anuja",25,90,"payal mam");

-- delete table students;

-- delete from students
-- where id=2;

-- delete from students
-- where name ="prajakta";



-- ---------------------------------
USE hefshinedb;

select * from product;
create table product(
ProductID int primary key,
ProductName varchar(100) not null,
Category varchar(50),
QuantityInStock int,
Price decimal(10,2),
manufacturer varchar(100),
createdData date default '2026-02-04'
); 

INSERT INTO Product(ProductID,ProductName, Category, QuantityInStock,Price, manufacturer)
VALUES(1,"WirelessMouse","Electronics",150,599.99,"Logitech"),
	  (2,"Bluetooth Speaker","Electronics",80,1299.99,"Sony"),
      (3,"Running Shoes","Footwear",60,3499.99,"Nike"),
      (4,"T-shirt","Clothing",200,499.99,"Puma"),
      (5,"Washing Machiene","Appliances",20,23999.99,"Samsung"),
      (6,"SmartPhone","Electronics",100,18999.00,"Realme"),
      (7,"Backpack","Accessories",75,1199.00,"Wildcraft"),
      (8,"LED Bulb pack","Home essentials",300,299.00,"Philips"),
      (9,"Keyboard","Electronics",95,999.00,"HP"),
      (10,"Water bottle","Kitchenware",180,249.00,"Milton"),
      (11,"Wrist Watch","Accessories",40,2099.00,"Fastrack"),
      (12,"Laptop stand","Office supplies",50,1499.00,"AmazonBasics"),
      (13,"Hair Dryer","Personal Care",25,1799.00,"Panasonic"),
      (14,"Microwave oven","Appliances",15,10999.00,"IFB"),
	  (15,"Jeans","Clothing",90,1599.00,"Levis");

SELECT * FROM Product;
  
--   INSERT Questions

--