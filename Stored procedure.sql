-- Stored procedure -precompiled collections db;

use hefshinedb;
 create table New_employees(
 id INT AUTO_INCREMENT PRIMARY KEY,
 first_name VARCHAR(50),
 last_name VARCHAR(50),
 department VARCHAR(50),
 salary DECIMAL(10,2),
 hire_date DATE
 );
 
 drop table New_employees;

INSERT INTO New_employees(first_name, last_name, department, salary, hire_date)
values
('John','Doe','IT',55000.00,'2021-04-15'),
('Emma','Watson','HR',48000.00,'2020-06-01'),
('Lima','Smith','Finance',62000.00,'2019-09-23'),
('Sophia','Brown','Marketing',51000.00,'2022-01-10'),
('William','Taylor','IT',58000.00, '2018-07-30');

select * from New_employees;

DELIMITER $$
CREATE PROCEDURE emp_hired_after_date(IN hr_date DATE)
BEGIN
      select * from New_employees where hire_date<hr_date;
END $$
DELIMITER ;

CALL  emp_hired_after_date()


-- 2 write a stored procedure named deleteEmployee BYid

DELIMITER $$
CREATE PROCEDURE DeleteEmployeeById(IN userid DATE)
BEGIN
      DELETE from New_employees where Id=userid;
END $$
DELIMITER ;

CALL DeleteEmployeeById(3);


-- 3. create a stored procedure to return the full name()

DELIMITER $$
CREATE PROCEDURE full_name(IN fullname VARCHAR(50))
BEGIN
     select concat(first_name, " ", last_name) as full_name from New_employees where p_id=id;
	
END $$
DELIMITER ;

CALL full_name(3);

-- 4
DELIMITER $$
CREATE PROCEDURE increase_salby_per(IN dept VARCHAR(50), IN percentage INT)
BEGIN
      UPDATE New_employees
      SET Salary =Salary + (Salary * percentage/100)
      where department=dept;
END $$
DELIMITER ;

CALL  increase_salby_per('IT',10) ;

