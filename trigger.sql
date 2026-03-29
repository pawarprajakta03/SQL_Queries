-- my sql- trigger
use hefshinedb;

show tables;
select * from employee1;

drop trigger
DELIMITER //
CREATE TRIGGER validate_salary
BEFORE INSERT ON employee1
FOR EACH ROW
BEGIN
        IF NEW.salary <0 THEN
            SET NEW.salary=0;
        END IF;
        
END //

DELIMITER ;        

INSERT INTO employee1 VALUES(24,"shravni",2300,2,3);
INSERT INTO employee1 VALUES(25,"prajakta",4300,2,3);

CREATE TABLE employee_audit(emp_id INT, action_type VARCHAR(50), action_date DATE);

DELIMITER //
CREATE TRIGGER after_employee_insert
AFTER INSERT ON employee1
FOR EACH ROW
BEGIN
   INSERT INTO employee_audit(emp_id, action_type, action_date)
   VALUES(NEW.emp_id, 'INSERT',NOW());
   END //
   
   DELIMITER ;
   
   DROP TRIGGER IF EXISTS after_employee_insert;
   
   select * from employee_audit;
   
INSERT INTO employee1 VALUES(26,"prachi",2500,2,3),
(27,"Anuja",4400,2,3);

   
