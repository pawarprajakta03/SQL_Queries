-- 18/02/2026
-- windows functions-wf 
-- set of rows is called a window
use hefshinedb;
select * from employee1;

-- row_number()

select name, salary,
row_number() over() as total_rows
from employee1;

select name, salary,
row_number() over(order by salary desc) as total_rows
from employee1;

-- rank()
select name, salary,
rank() over(order by salary asc) as total_rows
from  employee1;

 -- dense_rank()

select name, salary,
dense_rank() over(order by salary asc) as total_rows
from  employee1;

-- partition by
select name, manager_id, salary,
dense_rank() over(partition by manager_id order by salary asc) as total_rows
from  employee1;

-- Aggerate windows function


