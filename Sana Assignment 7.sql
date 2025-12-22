use school;

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(20),
    salary INT,
    manager_id INT
);

INSERT INTO employees (emp_id, emp_name, department, salary, manager_id) VALUES
(1, 'Arjun', 'HR', 40000, NULL),
(2, 'Neha', 'IT', 65000, 5),
(3, 'Rohan', 'IT', 55000, 5),
(4, 'Meera', 'Finance', 70000, NULL),
(5, 'Suresh', 'IT', 90000, 4),
(6, 'Alia', 'HR', 45000, 1),
(7, 'Karan', 'Finance', 75000, 4),
(8, 'Rahul', 'Marketing', 30000, NULL),
(9, 'Priya', 'Marketing', 35000, 8),
(10, 'Varun', 'IT', 50000, 5);

#List employees earning more than the average salary.
select emp_name,salary from employees 
where salary>(select avg(salary) from employees);

#Find employees who earn the maximum salary.
select emp_name,salary from employees 
where salary=(select max(salary) from employees);

#Find employees working in the same department as ‘Neha’.
select emp_name,department 
from employees 
where department=(select department from employees where emp_name="Neha");

#List employees whose salary is higher than Suresh’s salary.
select emp_name,salary 
from employees 
where salary>(select salary from employees where emp_name="Suresh");

#Show departments where the minimum salary is less than 40,000.
select department 
from employees 
where salary=(select min(salary) from employees group by department having min(salary) < 40000);

#Find employees who do not have a manager.
select emp_name
from employees
where manager_id IS NULL; 

#Find employees who report to the same manager as Rohan.
select emp_name
from employees
where manager_id = (select manager_id from employees where emp_name="Rohan");

#List employees in IT with salaries above the IT average.
select emp_name from employees
where department="IT"  and
salary > (select avg(salary) from employees where department="IT");

#Show employees whose salary is in the bottom 3.
SELECT emp_name,department,salary
FROM employee2
WHERE salary IN (SELECT salary FROM(
SELECT salary from employee2 ORDER BY salary LIMIT 3) as s);

#Show employees whose salary is within the top 3.
SELECT emp_name,department,salary
FROM employee2
WHERE salary IN (SELECT salary FROM(
SELECT salary from employee2 ORDER BY salary DESC LIMIT 3) as s);


#Find employees earning more than the HR department's average salary.
select emp_name from employees 
where salary > (select avg(salary) from employees where department="HR");

#List employees having the same salary as Priya.
select emp_name 
from employees 
where salary=(select salary from employees where emp_name="Priya") and emp_name != "Priya";

#Count employees who earn below overall average.
select count(*)
from employees 
where salary<(select avg(salary) from employees);

#Show employees whose manager earns more than 70,000.
select emp_name 
from employees
where manager_id in (select manager_id from employees where salary>70000);

#Display employees in departments where more than 2 employees work.
select emp_name,department
from employees 
where department in (select department from employees group by department having count(*)>2);

#Show departments where the average salary is above company average.
select department 
from employees 
group by department
having avg(salary)>(select avg(salary) from employees);

#Find the 2nd highest salary.
select salary 
from employees 
where salary != (select max(salary) from employees)
order by salary desc 
limit 1;

#Employees with salaries greater than the average salary of their manager’s team.
select emp_name from employees a 
where salary > (select avg(salary) from employees b where a.manager_id=b.manager_id);

#Show employees who work in a department where Suresh works.
SELECT emp_name, department
FROM employee2
WHERE department=(
	SELECT department FROM employee2 WHERE emp_name="Suresh");
    
#List employees whose manager earns the maximum salary.
SELECT emp_name, salary,manager_id
FROM employee2 WHERE manager_id IN(
SELECT emp_id FROM employee2 WHERE salary=
(SELECT MAX(salary) FROM employee2));

#Show employees whose salaries appear more than once.
SELECT emp_name, department,salary
FROM employee2
WHERE salary IN(
	SELECT salary FROM employee2 GROUP BY salary HAVING count(*)>1);
    
#List employees earning less than the minimum IT salary.
SELECT emp_name, salary, department
FROM employee2
WHERE salary < (
    SELECT MIN(salary)
    FROM employee2
    WHERE department = 'IT');
    
#Show employees with salaries higher than the Finance average salary.
SELECT emp_name, salary, department
FROM employee2
WHERE salary > (
    SELECT AVG(salary)
    FROM employee2
    WHERE department= 'Finance');
    
#Find employees earning exactly the 3rd highest salary.
SELECT emp_name, salary
FROM employee2
WHERE salary = (
    SELECT salary
    FROM employee2
    ORDER BY salary DESC
    LIMIT 1 OFFSET 2);

#List employees having salary in the same salary group as Meera’s department.
SELECT emp_name, department,salary
FROM employee2 WHERE department IN(
SELECT department FROM employee2 WHERE salary IN(
SELECT salary FROM employee2 WHERE department IN(
SELECT department FROM employee2 WHERE emp_name="Meera")));
