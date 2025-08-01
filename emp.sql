create database employee;
use  employee;
create table employee_emp(
employee_id int,
first_name varchar(30),
last_name varchar(10),
salary decimal(10,2),
joining_date varchar(50),
department varchar(20),
primary key(employee_id)
);


insert into employee_emp(employee_id,first_name,last_name,salary,joining_date,department)
values
(1,'Venkatesh','S',100000.00,'08/28/2015','Banking'),
(2,'Ragavi','P',75000.00,'08/28/2015','Business'),
(3,'Gopinath','C',50000.00,'03/02/2016','Pharma'),
(4,'Dinesh','G',50000.00,'03/02/2016','Insurance'),
(5,'Saibabu','E',40000.00,'07/08/2017','Software'),
(6,'Hasan','S',29000.00,'07/08/2017','Manufacturing'),
(7,'Diviya','P',33000.00,'07/08/2017','Healthcare'),
(8,'Arivindan','R',40000.00,'07/08/2017','Healthcare'),
(9,'Sathish','MD',45000.00,'03/02/2016','Automobile'),
(10,'Prasanth','PkP',34000.00,'03/02/2016','Insurance'),
(11,'Vijay','R',25684.00,'03/02/2016','Business'),
(12,'Sivakumar','K',54789.00,'03/02/2016','Software');

create table incentive(
employee_ref_id int,
incentive_date varchar(20),
insentive_amount decimal(10,2),
foreign key(employee_ref_id)references employee_emp(employee_id)
);

insert into incentive(employee_ref_id,incentive_date,insentive_amount)
values
(1,'01-feb-2016',5000.00),
(2,'01-feb-2016',3000.00),
(3,'01-feb-2017',4000.00),
(1,'01-jan-2017',4500.00),
(2,'01-jan-2017',3500.00);

-- 1. get all employee details from employee table
select * from employee_emp;

-- 2. get first_name, last_name from employee table
select first_name,last_name from employee_emp;

-- 3. get first_name from employee table using alias name "employee name"
select first_name as employee_name 
from employee_emp;

-- 4. get first_name in employee table in upper case
select upper(first_name)
from employee_emp;

-- 5. get first_name in employee table in lower case
select lower(first_name)
from employee_emp;

-- 6. get unique department from employee table
select distinct(department)
from employee_emp;

-- 7. select first three characters of first_name from employee table
select left(first_name,3) as 3_char
from employee_emp; 

-- 8. get position of 'a' in name 'ragavi' from employee table
select position('a' in 'Ragavi');

-- 9. get first_name from employee table after removing while spaces from the rightside
 select rtrim(first_name)
 from employee_emp;
 
 -- 10. get first_name from employee table after removing while spaces from the leftside
  select ltrim(first_name)
 from employee_emp;
 
 -- 11. get length of first_name from employee_table
 select length(first_name)
 from employee_emp;
 
 -- 12. get first_name from employee table after replacing 'a' with $
 select replace(first_name,'a','$')
 from employee_emp;
 
 -- 13. get first_name and last_name as single column from employee table as seperated a'_'
 select concat(first_name,'_',last_name)as combine
 from employee_emp;
 
 -- 14. get first_name joining year,joining month and joining date from the employee table
 select first_name,
 substring(joining_date,7,12)as syear,
 substring(joining_date,1,2)as smonth,
 substring(joining_date,4,2)as sdate
 from employee_emp;
 
 -- 15. get all employee details from the employee table order by first_name ascending
 select * from employee_emp order by first_name asc;
 
 -- 16.  get all employee details from the employee table order by first_name ascending
 select * from employee_emp order by first_name desc;
 
 -- 17. get all employee details from the employee table order by first_name asscending and salary decending
 select * from employee_emp order by first_name asc,salary desc;
 
 -- 18. get employee details from employee table whose employee name is"dinesh"
 select*from employee_emp where first_name='Dinesh';
 
 -- 19. get employee details from employee table whose employee name are "dinesh","Roy"
 select*from employee_emp where first_name='Dinesh' and 'Roy';
 
 -- 20. get employee details from employee table whose whose employee name are not "Dinesh" and "Roy"
 select*from employee_emp where first_name not in('Dinesh' and 'Roy');
 
 -- 21. get employee details from employee table whose first name starts with 's'
 select*from employee_emp where first_name like 's%';
 
 -- 22. get employee details from employee table whose first_name contains 'v'
 select*from employee_emp where first_name like '%v%';
 
 -- 23. get employee details from employee table whose first_name ends with 'n'
 select*from employee_emp where first_name like '%n';
 
 -- 24. get employee details from employee table whose first name ends with 'n' and name contains 4 letters
 select*from employee_emp where first_name like '___%n';
 
 -- 25. get employee details from employee table whose first name starts with 'j' and name contains 4 letters
  select*from employee_emp where first_name like 'j%___';
  
  -- 26. get employee details from employee table who's  salary greater than 6000
  select*from employee_emp
  where salary>60000;
  
  -- 27. get employee details from employee table who's salary less than 80000
  select*from employee_emp
  where salary<80000;
  
  -- 28. get employee details from employee table who's salary between 50000 and 80000
  select*from employee_emp
  where salary between 50000 and 80000;
  
  -- 29. get employee details from employee table whose name is venkatesh and ragavi
  select*from employee_emp
  where first_name='venkatesh' or first_name='Ragavi';
  
 -- 30. get names of employee from employee table who has '%' in last_name 
 select*from employee_emp where last_name='%';
 
 -- 31. get last name from employee table after replacing special character with while space 
 select replace(last_name, '!@#$%^&*()_+{}[]|\:;"<>,.?/~`', ' ') AS CleanedLastName
from employee_emp;

-- 32. get department,total salary with respect to a department from employee table
select department,sum(salary) as total_salary
from employee_emp
group by department;

-- 33. get department,total salary with respect to a department from employee table order by total salary decending
select department,sum(salary) as total_salary 
from employee_emp
group by department
order by total_salary;

-- 34. get department,no of employees in a department ,total salary with respect to a department from employee table oder salary decending
select  department,count(department),
sum(salary) as total_salary 
from employee_emp
group by department
order by total_salary desc;

-- 35. get department wise average salary from employee table ordered by salary ascending 
select  department,count(department),
sum(salary) as total_salary,
avg(salary) as avg_salary
from employee_emp
group by department
order by avg_salary asc;

-- 36. get department wise max salary from employee table ordered by salary ascending 
select  department,count(department),
sum(salary) as total_salary,
max(salary) as max_salary
from employee_emp
group by department
order by max_salary asc;

-- 37. get department wise min salary from employee table ordered by salary ascending 
select  department,count(department),
sum(salary) as total_salary,
min(salary) as min_salary
from employee_emp
group by department
order by min_salary asc;

-- 38. select no of employees joined with respect to year and month from employee table
select
  joining_date,
  COUNT(joining_date)
from employee_emp
group by joining_date
order by joining_date asc;
  
-- 39. select department,total salary with respect to a department from employee table where total salary greater than 800000 total_salary descending
select department,
sum(salary) as total_salary
from employee_emp
group by department
having total_salary > 800000
order by total_salary desc;

-- 40. select first_name,incentive amount from employee and incentives table for those employees who have incentives 
select first_name,insentive_amount 
from employee_emp sa join 
incentive va on sa.employee_id=va.employee_ref_id;
-- 41. select first_name, incentive amount from employee and incentives table for those who jave incentives and incentive greater than 3000
select first_name,insentive_amount 
from employee_emp sa join 
incentive va on sa.employee_id=va.employee_ref_id
where insentive_amount>3000;

-- 42. select first_name,incentive amount from employee and incentives table for all employes even if they didn't get incentives
select first_name,insentive_amount 
from employee_emp sa left join 
incentive va on sa.employee_id=va.employee_ref_id;

-- 43. select first_name,incentive amount from employee and incentives table for all employees evan if they didn't get incentives, incentive amount as 0 for those employees who didn't get incentives
select first_name,ifnull(insentive_amount,0) 
from employee_emp sa left join 
incentive va on sa.employee_id=va.employee_ref_id;

-- 44. select first_name,incentive amount from employee and incentives table  for all employees who got incentives using left jon
select first_name,insentive_amount 
from employee_emp sa left join 
incentive va on sa.employee_id=va.employee_ref_id
where va.insentive_amount is not Null
limit 0,1000;

-- 45. select max incentive with respect to employee from employee and incentives table using sub query
select employee_ref_id,insentive_amount
from incentive
where insentive_amount=(select max(insentive_amount)from incentive);

-- 46. select top 2 salary from employee list
select  salary
from employee_emp
order by salary desc
limit  2;

-- 47. select top n salary from employee list
select  salary
from employee_emp
order by salary desc
limit  5;

-- 49. select 2nd highest salary from employee table
select max(salary) as SecondHighestSalary
from employee_emp
where salary < (select max(salary) from employee_emp);

-- 50. select nth highest salary from employee table

select distinct salary
from employee_emp
order by salary desc
limit 1 offset 3;