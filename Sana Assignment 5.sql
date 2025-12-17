use company;

create table employee2(emp_id int, first_name varchar(10), last_name varchar(10), department varchar(10), salary double, hire_date date);

insert into employee2(emp_id, first_name, last_name, department, salary, hire_date)
values
(1,"John","Doe","IT",60000.00,"2019-01-10"),
(2,"Jane","Smith","HR",55000.00,"2018-03-05"),
(3,"Emily","Jones","IT",62000.00,"2020-07-23"),
(4,"Michael","Brown","Finance",70000.00,"2016-05-14"),
(5,"Sarah","Davis","Finance",69000.00,"2017-11-18"),
(6,"David","Johnson","HR",48000.00,"2021-09-10");

 #Find the average salary of employees in each department. 
 select department,avg(salary) as avg_salary
 from employee2
 group by department;
 
#Find the total number of employees hired after 2019. 
select hire_date,count(*) as no_of_emp,
(select count(*) from employee2 where year(hire_date)>2019) as total_count
from employee2
where year(hire_date)>2019
group by hire_date;

#List the departments and the total salary of all employees in each department, ordered by the total salary. 
select department,sum(salary) as total_salary
from employee2
group by department
order by sum(salary);

#Find the highest salary in the Finance department. 
select department,max(salary) as highest_salary
from employee2
where department="Finance";

#Get the top 3 highest-paid employees. 
select * from employee2
order by salary desc
limit 3;

#Find the department with the minimum average salary.
select department,avg(salary) as min_avg_sal
from employee2 
group by department
order by avg(salary)
limit 1;
  
#Display the total number of employees in each department, ordered by the number of employees. 
select department,count(*) as no_of_emp
from employee2 
group by department
order by count(*);

#Find the average salary of employees who were hired before 2020.  
select avg(salary) as avg_sal_bef_2020
from employee2 
where year(hire_date)<"2020";

#List the names of employees in the IT department ordered by hire date, with the most recently hired employees first. 
select first_name, last_name,hire_date
from employee2
where department="IT"
order by hire_date desc;

#Find the sum of salaries for all employees hired after January 1, 2019, ordered by salary. 
select hire_date,salary,(select sum(salary) from employee2
where hire_date>"2019-01-01") sum_of_sal
from employee2
where hire_date>"2019-01-01"
order by salary;

#Get the employee with the lowest salary in the HR department. 
select * from employee2 
where department="HR"
order by salary
limit 1;

#Find the total salary paid to employees in each department, but limit the result to the top 2 highest-paying departments.  
select department,sum(salary) sum_salary from employee2 
group by department 
order by sum(salary) desc
limit 2;

#List all employees hired after 2018, ordered by salary, and show only the first 4 employees.  
select * from employee2
where year(hire_date)>"2018"
order by salary
limit 4;

#Find the highest salary in the IT department, but limit the results to the top 1 result.   
select max(salary) 
from employee2
where department="IT";

#Get the average salary of employees in each department and list only departments with an average salary greater than $60,000.  
select department,avg(salary) avg_salary
from employee2
group by department
having avg(salary)>60000;