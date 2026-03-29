-- view statement
-- view is created with the create view statement
-- view always shows up-to-data
-- update view -create or replace view

use hefshinedb;
-- Views

select * from Product;
create view Price_above_5k as
select ProductID,ProductName,Price
from Product
where Price >5000;

select * from Price_above_5k;

select * from Employee1;
select * from Department;

create 

