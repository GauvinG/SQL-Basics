use sql_practice;
select * from employees;
select * from employees where name like 'a%' or name like 'e%';

select * from employees order by age;
select * from employees order by age DESC;

select distinct department from employees where department is not NULL order by department;
select * from employees where department = 'IT' order by salary DESC;
select * from employees where salary is not NULL order by salary DESC limit 3;
select * from employees where age is not NULL order by age limit 5;
select * from employees where salary is not NULL order by salary limit 3;
select * from employees where department = 'IT' order by age DESC limit 1;
select * from employees where salary is not NULL order by salary DESC limit 1 OFFSET 1; -- OFFSET chooses how many to skip from the top
select * from employees where salary is not NULL order by salary DESC limit 1 OFFSET 2;

-- Question 2 — Recruitment directory
-- Retrieve the names of employees who fulfil the following requirements.
-- - Their names contain exactly five characters.
-- - Their salary is greater than 45,000.
-- - They have a known city.
-- Display their names alphabetically in descending order.

select * from employees where name like '_____' and salary > 45000 and city is NOT NULL order by name DESC;


-- HOMEWORK
-- Question 1 — Employee performance
-- A company wants to reward its three highest-paid employees from the IT and Finance departments.

-- Only employees younger than 32 are eligible.

-- Display the employee name, department and salary. Sort by salary in descending order. If two employees have the same salary, display their names alphabetically.

-- Question 3 — Salary analysis
-- Find the third-highest distinct salary among employees who do not live in Paris.

-- Exclude employees with missing salaries or unknown cities.

-- Display the result under the heading third_highest_salary.