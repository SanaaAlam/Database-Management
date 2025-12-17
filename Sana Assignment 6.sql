use company;

create table Employee1(emp_id int, emp_name varchar(20), dept_id varchar(10), salary int);

INSERT INTO EMPLOYEE1(emp_id, emp_name, dept_id, salary)
VALUES
(1,"John",101,50000),
(2,"Emma",101,65000),
(3,"Raj",102,45000),
(4,"Meera",103,70000),
(5,"Ravi",102,48000),
(6,"Naina",103,52000),
(7,"Alex",101,58000);

CREATE TABLE DEPARTMENT(dept_id varchar(10), dept_name varchar(10));

INSERT INTO DEPARTMENT(dept_id, dept_name)
VALUES
(101,"Sales"),
(102,"Marketing"),
(103,"Finance"),
(104,"HR");

#Display employee names with their department name.
SELECT e.emp_name,d.dept_name
from employee1 e 
join department d
on e.dept_id=d.dept_id;

#List all employees including those with no matching department.
select e.emp_name,d.dept_name
from employee1 e 
left join department d
on e.dept_id=d.dept_id;

#List all departments even if there are no employees.
select e.emp_name,d.dept_name
from employee1 e 
right join department d
on e.dept_id=d.dept_id;

#Show employees from the Sales department.
select e.emp_name
from employee1 e 
left join department d
on e.dept_id=d.dept_id
where d.dept_name='Sales';

#Find the top 3 highest paid employees.
select * from employee1
order by salary desc
limit 3;

#Find employees earning more than 50,000 from Marketing.
select e.emp_name,e.salary
from employee1 e 
left join department d
on e.dept_id=d.dept_id
where e.salary=50000 and d.dept_name='Marketing';

#Count employees in each department.
select d.dept_id,d.dept_name,count(e.emp_name) count_of_emp
from employee1 e 
right join department d
on e.dept_id=d.dept_id
group by d.dept_id,d.dept_name;

#Show departments having more than 2 employees.
select d.dept_id,d.dept_name,count(e.emp_name) count_of_emp
from department d
left join employee1 e
on d.dept_id=e.dept_id
group by d.dept_id,d.dept_name
having count(e.emp_name)>2;

#Show highest salary in each department.
select d.dept_id,d.dept_name,max(e.salary) highest_sal
from employee1 e
right join department d
on e.dept_id=d.dept_id
group by d.dept_id,d.dept_name;

#Show employees whose salary is above department average.
select e.emp_name,d.dept_name,e.salary
from employee1 e 
inner join department d
on e.dept_id=d.dept_id
where e.salary>(select avg(salary) from employee1 where e.dept_id=d.dept_id)
order by e.salary;

#Show employees and their departments sorted by department name.
select e.emp_name,d.dept_name
from employee1 e
left join department d
on e.dept_id=d.dept_id
order by d.dept_name;

#List the 2 lowest-paid employees with department names.
select e.emp_name,d.dept_name,e.salary
from employee1 e
left join department d
on e.dept_id=d.dept_id
order by e.salary 
limit 2;

#Show total salary expenditure per department.
select d.dept_name,sum(e.salary) total_sal
from employee1 e
right join department d
on e.dept_id=d.dept_id
group by d.dept_name;

#Show departments where the total salary spent is more than 150,000.
select d.dept_name,sum(e.salary) total_sal
from employee1 e
right join department d
on e.dept_id=d.dept_id
group by d.dept_name
having sum(e.salary)>150000;

#Show employees who belong to departments starting with 'S'.
select e.emp_name,d.dept_name
from employee1 e
left join department d
on e.dept_id=d.dept_id
where d.dept_name like "S%";

#Find employees whose salary is the highest in their department.
select e.emp_name,e.salary,d.dept_name
from employee1 e
left join department d
on e.dept_id=d.dept_id
where e.salary in (select max(salary) from employee1 group by dept_id);

#Show employees and departments sorted by salary descending.
select e.emp_name,d.dept_name,e.salary
from employee1 e
left join department d
on e.dept_id=d.dept_id
order by e.salary desc;

#Count how many employees earn above 50,000 per department.
select d.dept_name,count(*) employees_who_earn_above_50000_per_department
from employee1 e
right join department d
on e.dept_id=d.dept_id
where e.salary>50000
group by d.dept_name;

#Show employee name, department, and salary for employees between 45,000 and 60,000.
select e.emp_name,d.dept_name,e.salary
from employee1 e
inner join department d
on e.dept_id=d.dept_id
where e.salary between 45000 and 60000
order by e.salary;

#Find departments with no employees.
select d.dept_name
from employee1 e
right join department d
on e.dept_id=d.dept_id
where e.emp_name is null;
