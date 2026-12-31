use sql_practice;

select count(*) as total_employees from employees;
select count(distinct name) as distinct_names from employees;

select count(*) from employees where age < 30;
select count(*) from employees where salary between 50000 and 80000;
select count(distinct department) from employees;

select count(*) from employees where age is NULL;

select sum(salary) as total_salary from employees;
select sum(salary) as total_salary from employees where department = 'IT';
select sum(salary*0.1) as total_bonus from employees;
select avg(salary) as avg_salary from employees;
select round(avg(age),1) as avg_age from employees;
select salary from employees order by salary DESC limit 1;
select max(salary) from employees;
select min(salary) from employees;
select max(age), min(age) from employees;


-- A company has decided to provide a 12% annual bonus to employees who satisfy the following requirements.

-- Work in IT or Finance.
-- Earn at least 70,000.
-- Are younger than 32.
-- Write a query to display the number of eligible employees and the total bonus expenditure, rounded to two decimal places.

select count(*) as eligible_employees,
 round(sum(salary*0.12),2) as total_bonus 
 from employees where department in ('IT','Finance')
  and salary >= 70000 and age < 32;

-- Find the difference between the highest salary and the average salary of employees working in IT.

-- Round the result to the nearest integer.

select round(max(salary) - avg(salary)) as difference from employees where department = 'IT';

-- HOMEWORK
-- 1. Find the total number of employees aged 25 to 30, inclusive.
select count(*) from employees where age between 25 and 30;
-- 2. Find the average salary of employees outside the HR department. Exclude unknown departments.
-- 3. Calculate the total monthly salary expenditure based on recorded salaries.
-- 4. Find the number of unique cities where employees earning more than 60,000 live.
-- 5. Find the difference between the highest and lowest salaries of IT employees.
-- 6. Calculate the average salary of employees whose names start with A, E, I, O or U.
-- 7. Find the percentage of employees whose salary information is missing. Round it to two decimal places.
-- 8. Calculate the total additional annual expenditure if every employee earning less than 60,000 receives a 20% increment.
-- 9. Find the difference between the average salary and the lowest salary.
-- 10. Find the total number of employees with complete department, city and salary information.

-- The HR department wants to identify employees who have at least one missing value in their department, city or salary.

-- Return the total number of such employees.



-- Calculate the difference between the number of recorded salaries and the number of unique recorded salaries.