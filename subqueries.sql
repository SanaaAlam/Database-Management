CREATE TABLE emp (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    dept_id INT,
    salary INT,
    age INT
);

INSERT INTO emp (emp_id, emp_name, dept_id, salary, age) VALUES
(1, 'John', 101, 50000, 28),
(2, 'Emma', 101, 65000, 32),
(3, 'Raj', 102, 45000, 26),
(4, 'Meera', 103, 70000, 38),
(5, 'Ravi', 102, 48000, 30),
(6, 'Naina', 103, 52000, 29),
(7, 'Alex', 101, 58000, 31);

CREATE TABLE depart (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);

INSERT INTO depart (dept_id, dept_name) VALUES
(101, 'Sales'),
(102, 'Marketing'),
(103, 'Finance');

#Find employees whose salary is greater than average salary.
select emp_id,emp_name,salary from emp 
where salary>(select avg(salary) from emp);

#Find employees who work in the sales department.
select * from emp 
where dept_id=(select dept_id from depart where dept_name="Sales");

#find the highest paid emp
select * from emp 
where salary=(select max(salary) from emp);

#find employees older than the youngest emp
select * from emp 
where age>(select min(age) from emp);

#list emp who earn more than join
select * from emp 
where salary>(select salary from emp where emp_name="John");

#find emp in department where the average sal is above 50000
select emp_name from emp 
where dept_id in 
		(select dept_id from emp 
		group by dept_id
		having avg(salary)>50000);
        
#find emp whose sal is sec highest
select emp_name, salary from emp 
where salary != (select max(salary) from emp)
order by salary desc
limit 1;

#find the emp in the same dept as emma
select * from emp 
where dept_id in 
		(select dept_id from emp where emp_name="Emma");
        
#9.list dept that have more than 2 emp
select dept_name from depart
where dept_id in 
		(select dept_id from emp group by dept_id having count(*)>2);


# 12.find emp whose sal is above department avg
select emp_name,salary 
from emp 
where salary in 
		(select avg(salary) from emp group by dept_id having salary);

#list emp who are younger than emma 
select emp_name, age
from emp 
where age<(select age from emp where emp_name="Emma");
        
#find emp who do not work in any departmnt present in the department table
select emp_name
from emp 
where dept_id not in 
		(select dept_id from depart);

#find the top 2 highest salary using a subquery
select emp_name,salary
from emp
where salary in (
		select salary
        from (
			select distinct salary
			from emp
            order by salary desc
            limit 2) as t
);

#count emp in the deaprtment with the highest avg salary !!!
SELECT COUNT(*)
FROM emp
WHERE dept_id = (
    SELECT dept_id
    FROM emp
    GROUP BY dept_id
    ORDER BY AVG(salary) DESC
    LIMIT 1
);
        
#display emp whose sal is below dept avg !!!
select emp_name
from emp a
where salary < (select avg(salary) from emp b where a.dept_id=b.dept_id);

select avg(salary),dept_id from emp group by dept_id;

#18.find emp whose age is greater than the avg age
select emp_name
from emp a
where age > (select avg(age) from emp);

#find emp who belong to depatrmnet starting with "M"
select emp_name from emp
where dept_id in (select dept_id from depart where dept_name like "M%");

#find emp who do not have same salary as anyone else
select emp_name from emp
where salary in (select distinct salary from emp);