show databases;
use joinsdb;
show tables;
select * from departments;
select * from employees;

-- inner join --> return only the matching rows from both tables.

select e.employeeid, e.employeename , e.departmentid, d.departmentname,d.departmentid  
from employees e join departments d on e.departmentid=d.departmentid;

-- left join --> return all records from the left table and the 
-- matching records from the right table.

select e.employeeid, e.employeename , e.departmentid, d.departmentname,d.departmentid
from employees e left join departments d on e.departmentid=d.departmentid;

select e.employeeid, e.employeename , e.departmentid, d.departmentname,d.departmentid
from departments d left join employees e on e.departmentid=d.departmentid;

-- right join --> return all records from the right table and the 
-- matching records from the left table.

select e.employeeid, e.employeename , e.departmentid, d.departmentname,d.departmentid
from employees e right join departments d on e.departmentid=d.departmentid;

select e.employeeid, e.employeename , e.departmentid, d.departmentname,d.departmentid
from departments d right join employees e on e.departmentid=d.departmentid;

use world;
select * from city;
select * from country;

select c.id, c.name, c.countrycode , cn.code, cn.name 
from city c inner join country cn on c.countrycode=cn.code;

-- cross join --> return the cartesian product of two tables combine every row of the
--  row of the first table with every row of the second table.

select c.id, c.name, c.countrycode , cn.code, cn.name 
from city c cross join country cn;

select c.id, c.name, c.countrycode , cn.code, cn.name 
from city c inner join country cn;

use employee;
select database();
show tables;
select * from employeess;

-- self join --> a table when joined with itself.
select e.emp_id, e.emp_name , e.manager_id, m.emp_id,m.emp_name 
from employeess e join employeess m on e.manager_id = m.emp_id;

-- que --> find that employees whose job_title is same as of it the 
-- job_title of it mmanager.
select e.emp_id , e.emp_name , e.job_title , m.emp_id, m.emp_name,
 m.job_title from employeess as e join employeess as m
 on e.manager_id = m.emp_id and e.job_title = m.job_title;
 
 -- que--> show employees whose salary is greater than manager salary.
 select e.emp_id, e.emp_name , e.salary , m.emp_id,m.emp_name ,
 m.salary from employeess e join employeess m 
 on e.manager_id = m.emp_id and e.salary>m.salary;
 
 -- que --> show all the employees name with all the managers name 
 select e.emp_name as emp_name ,m.emp_name as manager_name
 from employeess e left join employeess m on e.manager_id = m.emp_id;
 
 -- que --> show employee and grand manager
 select e.emp_id,e.emp_name ,e.manager_id, m.emp_id, m.emp_name , m.manager_id 
 from employeess e join employeess m on e.manager_id=m.emp_id;
 
select e.emp_id,e.emp_name ,e.manager_id, m.emp_id, m.emp_name ,
m.manager_id ,supermngr.emp_id , supermngr.emp_name
from employeess e left join employeess m on (e.manager_id=m.emp_id)
left join employeess as supermngr on (m.manager_id = supermngr.emp_id);
 

 
-- que --> find the employees who are also the manager.








