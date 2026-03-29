use hefshinedb;
show tables;

select * from Product;


 select Category, count(*) as total_product
from Product
group by Category
ORDER BY total_product ASC;


select Manufacturer , avg(price) as avg_price
from Product
group by Manufacturer;

select Category, sum( QuantityInStock) as total_stock
from product
group by Category;



