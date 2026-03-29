CREATE DATABASE college;

USE college;

CREATE TABLE student (
id INT PRIMARY KEY,
NAME VARCHAR(50),
age INT NOT NULL);

SELECt * FROM student;
drop table student;
INSERT INTO student(id,name,age) 
VALUES
(1,"prajakta",16),
(2,"sneha",12);

-- CREATE DATABASE IF NOT EXISTS college;
-- DROP DATABASE IF EXISTS college;
 -- SHOW DATABASES;
 -- SHOW TABLES;





