 -- joins
 use hefshinedb;
 create table Department(Dept_ID int primary key, Dept_Name varchar(50), location varchar(50));
 insert into Department values
 (1,"hr","pune"),
 (2,"IT","mumbai"),
 (3,"Finance ","delhi"),
 (4,"Marketings","pune"),
 (5,"Sales","benglore");
 
 Drop Table Department;
 
 CREATE TABLE Employee(Emp_ID INT PRIMARY KEY,Emp_Name VARCHAR(50), Salary DECIMAL(10,2),Dept_ID INT, Manager_ID INT, FOREIGN KEY (Dept_ID) REFERENCES Department(Dept_ID));
 INSERT INTO Employee VALUES
 (101,"Amit",60000,2,NULL),
 (102,"Neha",45000,1,101),
 (103,"Ravi",70000,2,101),
 (104,"Priya",50000,3,101),
 (105,"Suresh",30000,NULL,102),
 (106,"Anita",80000,4,103),
 (107,"Karan",55000,2,103);
 
 drop Table Employee;
 SELECT * from Department;
 SELECT * from Employee;
 
-- Inner Join

-- 1.	Display employee names along with their department names.
SELECT e.Emp_Name, d.Dept_Name 
FROM Employee e
INNER JOIN Department d 
ON e.Dept_ID = d.Dept_ID;


-- 2.	Show all employees working in the 'IT' department.
SELECT e.Emp_Name, d.Dept_Name 
FROM Employee e
INNER JOIN Department d 
ON e.Dept_ID = d.Dept_ID 
WHERE d.Dept_Name = 'IT';


-- 3.	List department names and the number of employees in each department.
SELECT d.Dept_Name, COUNT(e.Emp_ID) AS Total_Employees 
FROM Department d
INNER JOIN Employee e 
ON d.Dept_ID = e.Dept_ID 
GROUP BY d.Dept_Name;


-- 4.	Display employee names, salaries, and department locations.
SELECT e.Emp_Name, e.Salary, d.Location 
FROM Employee e
INNER JOIN Department d 
ON e.Dept_ID = d.Dept_ID;


-- 5.	Find employees whose salary is greater than the average salary of their department.
SELECT e.Emp_Name, e.Salary, d.Dept_Name 
FROM Employee e
INNER JOIN Department d 
ON e.Dept_ID = d.Dept_ID 
WHERE e.Salary > (
SELECT AVG(Salary) 
FROM Employee
WHERE Dept_ID = e.Dept_ID
);

-- left Joins

-- 6.	Display all employees and their department names (including employees who are not assigned to any department).
SELECT e.Emp_Name, d.Dept_Name 
FROM Employee e
LEFT JOIN Department d 
ON e.Dept_ID = d.Dept_ID;


-- 7.	List all departments and the employees working in them, including departments with no employees.
SELECT d.Dept_Name, e.Emp_Name 
FROM Department d
LEFT JOIN Employee e 
ON d.Dept_ID = e.Dept_ID;


-- 8.	Show employee name, department name, and if the department is NULL, show ‘No Department Assigned’.
SELECT e.Emp_Name,
COALESCE(d.Dept_Name, 'No Department Assigned') AS Department 
FROM Employee e
LEFT JOIN Department d 
ON e.Dept_ID = d.Dept_ID;


-- 9.	Display all employees along with department location, if available.
SELECT e.Emp_Name, d.Location 
FROM Employee e
LEFT JOIN Department d 
ON e.Dept_ID = d.Dept_ID;


-- 10.	Find employees who are not assigned to any department.
SELECT e.Emp_Name 
FROM Employee e
LEFT JOIN Department d 
ON e.Dept_ID = d.Dept_ID 
WHERE d.Dept_ID IS NULL;

-- right Joins

-- 11.	Display all department names and the employees working in them, including departments with no employees.
SELECT d.Dept_Name, e.Emp_Name 
FROM Employee e
RIGHT JOIN Department d 
ON e.Dept_ID = d.Dept_ID;


-- 12.	Show employee names and department names using RIGHT JOIN.
SELECT e.Emp_Name, d.Dept_Name 
FROM Employee e
RIGHT JOIN Department d 
ON e.Dept_ID = d.Dept_ID;


-- 13.	Find the total salary of employees in each department, including departments that have no employees.
SELECT d.Dept_Name, SUM(e.Salary) AS Total_Salary 
FROM Employee e
RIGHT JOIN Department d 
ON e.Dept_ID = d.Dept_ID 
GROUP BY d.Dept_Name;


-- 14.	Display department name and employee name where employees exist, otherwise show department with ‘No Employee’.
SELECT d.Dept_Name,
COALESCE(e.Emp_Name, 'No Employee') AS Employee 
FROM Employee e
RIGHT JOIN Department d 
ON e.Dept_ID = d.Dept_ID;


-- 15.	List all departments located in ‘Pune’ along with their employees using RIGHT JOIN.
SELECT d.Dept_Name, e.Emp_Name 
FROM Employee e
RIGHT JOIN Department d 
ON e.Dept_ID = d.Dept_ID 
WHERE d.Location = 'Pune';
 
 -- Cross Joins
 
-- 16.	Display all possible combinations of employees and departments.
SELECT e.Emp_Name, d.Dept_Name 
FROM Employee e
CROSS JOIN Department d;


-- 17.	Show all pairs of employee names and department names where employee salary > 50000.
SELECT e.Emp_Name, d.Dept_Name 
FROM Employee e
CROSS JOIN Department d 
WHERE e.Salary > 50000;


-- 18.	Create a list of every employee and every department (useful for generating test data).
SELECT e.Emp_ID, e.Emp_Name, d.Dept_ID, d.Dept_Name 
FROM Employee e
CROSS JOIN Department d;


-- 19.	Display employee name and their manager name using SELF JOIN.
SELECT e.Emp_Name AS Employee, m.Emp_Name AS Manager 
FROM Employee e
LEFT JOIN Employee m 
ON e.Manager_ID = m.Emp_ID;


-- 20.	Join Employee, Department, and Salary tables to display: Employee Name, Department Name, Basic Salary, Bonus, and Total Pay.
-- SELECT e.Emp_Name, d.Dept_Name, s.Basic_Salary, s.Bonus, (s.Basic_Salary + s.Bonus) AS Total_Pay
-- FROM Employee e
-- INNER JOIN Department d 
-- ON e.Dept_ID = d.Dept_ID 
-- INNER JOIN Salary s 
-- ON e.Emp_ID = ;

SELECT e.Emp_Name, d.Dept_Name, l.Location
FROM Employee e
JOIN Department d 
ON e.Dept_ID = d.Dept_ID
JOIN Location l 
ON d.Location_ID = l.Location_ID;
