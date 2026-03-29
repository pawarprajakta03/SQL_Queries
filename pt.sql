CREATE DATABASE company;

USE company;

CREATE TABLE employ(
id INT PRIMARY KEY,
NAME VARCHAR(50),
Salary INT);

DROP TABLE employ;
SELECT * FROM employ;
INSERT INTO employ(id, NAME, Salary)
VALUES
(1,"adam",25000),
(2,"bob",30000),
(3,"sneha",40000);
