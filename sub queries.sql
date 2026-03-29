-- SubQuery- query inside query or nested query
-- a)single row subquery-return single row single col
-- b)multiple row subquery-multiple rows
-- with in any and all
-- c)multiple col-multiple col
-- d) corellated sub query-ref cols of the outer query
-- e)

use hefshinedb;
select * from Employee;
select * from department;

-- Create table department

CREATE TABLE department (
dept_id INT PRIMARY KEY,
dept_name VARCHAR(50)
);

INSERT INTO department (dept_id, dept_name) VALUES
(1, 'HR'),
(2, 'Finance'),
(3, 'Engineering'),
(4, 'Sales'),
(5, 'Marketing');

-- Create employees table

CREATE TABLE employee1 (
    EMP_ID INT PRIMARY KEY,
    NAME VARCHAR(50),
    SALARY DECIMAL(10, 2),
    MANAGER_ID INT,
    DEPARTMENT_ID INT
);

-- Insert data into employees
INSERT INTO employee1 (EMP_ID, NAME, SALARY, MANAGER_ID, DEPARTMENT_ID) VALUES
(1, 'Alice', 8000, NULL, 1),
(2, 'Bob', 7500, 1, 2),
(3, 'Charlie', 7200, 1, 3),
(4, 'David', 9000, 2, 2),
(5, 'Emma', 8500, 2, 3),
(6, 'Frank', 9000, NULL, 1),
(7, 'Grace', 7000, 3, 3),
(8, 'Henry', 6900, 3, 3),
(9, 'Irene', 7300, 2, 2),
(10, 'Jack', 7100, NULL, 3),
(11, 'Kathy', 8700, 4, 1),
(12, 'Liam', 6400, 5, 1),
(13, 'Mona', 7900, 6, 2),
(14, 'Nina', 8100, 6, 3),
(15, 'Oscar', 7600, 4, 2),
(16, 'Peter', 7800, 5, 1),
(17, 'Quinn', 6950, 7, 3),
(18, 'Rachel', 8450, 4, 3),
(19, 'Steve', 7700, 8, 2),
(20, 'Tina', 9100, NULL, 1);
-- 1.find the 
select * from employee1
where salary=(select max(salary) from employee1);

-- 2
select * from employee1
where Department_ID in (select Department_ID
                        from employee1
                        where salary=(select min(salary) from employee1));

select min(salary) from employee1;

-- 3
select name,salary
from employee1
where salary = (select max(salary) from employee1);

-- 4
select * from employee1
where name not in (select name
                     from employee1 
					 where Manager_ID is not null);
                     
  -- 5
select department_id
from employee1
where 5> select;

-- 6
select name, department_id
from employee1
where department_id=(select department_id from employee1 where name="Grace");
  -- 7
  select name, salary
  from employee1
  where salary > ANY(select salary from employee1 where department_id=3);
                     
-- 8
select name, salary
from employee1
where salary <(select max(salary) from employee1 where department_id=2);

-- 9 important questions for interviews
select name, salary
from employee1
where salary > (select max(salary) from employee1 where salary<(select max(salary) from employee1));

