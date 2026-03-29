use abc;
CREATE TABLE Employees2(
    emp_id INT,
    name VARCHAR(50),
    department VARCHAR(50),
    salary INT,
    city VARCHAR(50)
);

INSERT INTO Employees2 VALUES 
(101, 'Amit', 'HR', 35000, 'Pune'),
(102, 'Neha', 'IT', 50000, 'Mumbai'),
(103, 'Rahul', 'Finance', 45000, 'Delhi'),
(104, 'Priya', 'IT', 52000, 'Bangalore'),
(105, 'Karan', 'Marketing', 40000, 'Chennai'),
(106, 'Sneha', 'HR', 37000, 'Hyderabad'),
(107, 'Rohan', 'IT', 55000, 'Pune'),
(108, 'Pooja', 'Finance', 48000, 'Mumbai'),
(109, 'Arjun', 'Marketing', 42000, 'Delhi'),
(110, 'Meena', 'HR', 36000, 'Bangalore');

select * from Employees2;

-- update
UPDATE Employees2
SET city ="chennai"
where emp_id =102;

-- delete data

DELETE FROM Employees2
where emp_id=103;

-- Add new column (Alter)

ALTER TABLE Employees2
ADD income INT;

-- update salary

UPDATE Employees2
SET salary =85000
WHERE emp_id=102;

-- select specifics col
select name, salary FROM Employees2;

-- drop table
DROP TABLE Employees2;

--  perform multiple clauses
-- WHERE 
select * 
from Employees2
WHERE department ="IT";

-- DISTINCT
select DISTINCT city
from Employees2;

-- ORDER BY
select * from Employees2
order by salary desc;

-- And
select * from Employees2
where city ="Mumbai" AND salary>35000;

-- OR
select * from Employees2
where city="Pune" or city ="Mumbai";

-- BETWEEN 
select * from Employees2
where salary BETWEEN 40000 and 50000;

-- IN 
select * from Employees2
where city in ("Pune","Delhi");

-- limit
select * from Employees2
where name like "R%";

-- group by
select department, count(*) as total_c
from Employees2
group by department;

-- HAVING Clause
SELECT department, AVG(salary)
FROM Employees2
GROUP BY department
HAVING AVG(salary) > 40000;

-- LIMIT Clause (MySQL)
SELECT * 
FROM Employees2
LIMIT 4 offset 1;


