use hefshinedb;

-- 1.	Show all products whose name starts with the letter 'W'.
select * from Product
where ProductName like "w%";


-- 2.	Display all products whose category contains the word 'Electronics'.
select * from Product
where Category like "%Electronics%";


-- 3.	Retrieve products whose manufacturer name ends with the letter 's'.

select * from Product
where Category like "%s";

-- 4.	Find all products whose name contains the word 'Smart'.
select * from  Product
where ProductName like "%Smart%";

-- 5.	List all products where the manufacturer name starts with 'S'.
select * from Product
where manufacturer like "S%";

-- 6.	Show all products where the category name contains the letter 'a'.

select * from Product
where Category like "%a%";



-- 7.	Display all products whose name has 'LED' anywhere in it.
select * from Product
where ProductName like "%LED%";


-- 8.	Find all products where the manufacturer name contains 'son'.
select * from Product
where manufacturer like "%Son%";

-- 9.	Retrieve all products whose category starts with 'Clo'.
select * from Product
where Category like "clo%";
-- 10.	Show all products where the product name ends with the letter 'e'.
select * from Product
where ProductName like "%e";



-- 1.	Show all products whose name starts with ‘W’ followed by any one character.
  select * from Product
  where ProductName like "_w";


-- 2.	Display all products where the category’s second letter is ‘l’.
SELECT * FROM product
WHERE Category LIKE "_l%";

-- 3.	Retrieve products whose manufacturer name starts with any letter and then ‘a’.
SELECT * FROM product
WHERE manufacturer LIKE "_a%";

-- 4.	Find all products whose product name has ‘a’ as the third character.
SELECT * FROM Product
WHERE ProductName LIKE "__a%";

-- 5.	List products whose category starts with ‘A’ and the second letter can be anything.
SELECT * FROM Product
WHERE Category LIKE "A_";

-- 6.	Show all products whose manufacturer name has ‘n’ as the fourth letter.
SELECT * FROM Product
WHERE manufacturer LIKE "___n%";

-- 7.	Display all products where the category has exactly ten characters.
SELECT * FROM Product
WHERE Category LIKE "__________";

-- 8.	Find products whose name starts with ‘S’ and third letter is ‘a’.
SELECT * FROM Product
WHERE ProductName LIKE "S_a%";

-- 9.	Retrieve all products where the manufacturer name’s second letter is ‘o’.
SELECT * FROM Product
WHERE manufracturar LIKE "_o%";

-- 10.	Show all products whose category ends with ‘e’ and has exactly five letters.
SELECT * FROM Product
WHERE Category LIKE "____e";

---- string function
select concat('hello',' ', 'world');

select length('open Ai');

select char_length('_abc');

select lower('python');

select upper('programming language');

select trim(' hello ');

select substring('database',1,4);

select replace('2025-02-15','_','/');


select instr('hello world','world');

select reverse('hello');

select lpad('7',3,'10');

select right('abcdef','3');

--- numeric function

select abs(-10);

select ceil(4.2);

select floor(4.8);

select round(3.14159,2);

select mod(10,3);

select power(2,3);

select sqrt(16);

select rand();

select truncate(3.14159,2);

select sign(-7);

--- date and time 
select now();

select curdate();

select curtime();

select case
when Price
select date("2025-05-15 ,10:00:00");

select time("2025-05-15 ,10:00:00");

select date_add("2025-05-15", interval 5 day);

select datediff("2025-05-15",)
