-- my sql indexing
-- we have to indexing for the frequently search
-- .create index-duplicate allowed
-- .create uniq index-duplicate not allowed
-- composit idx-
 -- drop index
 
 use hefshinedb;
 select * from employee1;
 -- simple index
 create index idx_Emp_name
 on Employee1(NAME);
 
 -- composite indx
 create index idx_sal_deptid
 on Employee1(salary, DEPARTMENT_ID);
 
 -- Unique idx
 create unique index idx_empid
 on Employee1(EMP_ID);
 
 show index from employee1
 
