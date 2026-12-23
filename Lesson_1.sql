show DATABASES;
create DATABASE if not EXISTS sql_practice;
use sql_practice;
show TABLES;
create TABLE employees(
    employee_ID INT primary KEY,
    name VARCHAR(50),
    department VARCHAR(50),
    age INT,
    salary INT,
    city VARCHAR(50)
);
insert into employees VALUES
(1, 'Alice', 'IT', 25, 75000, 'London'),
(2, 'James', 'HR', 32, 55000, 'Manchester'),
(3, 'Olivia', 'Finance', 28, 68000, 'Birmingham'),
(4, 'Noah', 'Marketing', 35, 62000, 'Liverpool'),
(5, 'Emma', 'Sales', 29, 58000, 'Leeds'),
(6, 'Liam', 'IT', 41, 85000, 'Bristol'),
(7, 'Sophia', 'HR', 26, 49000, 'Sheffield'),
(8, 'Lucas', 'Finance', 38, 72000, 'Glasgow'),
(9, 'Amelia', 'Marketing', 31, 64000, 'Edinburgh'),
(10, 'Ethan', 'Sales', 24, 45000, 'Cardiff'),
(11, 'Mia', 'IT', 33, 78000, 'Oxford'),
(12, 'Mason', 'Finance', 45, 92000, 'Cambridge'),
(13, 'Isabella', 'HR', 27, 52000, 'Nottingham'),
(14, 'Logan', 'Marketing', 36, 67000, 'Newcastle'),
(15, 'Ava', 'Sales', 30, 61000, 'Southampton'),
(16, 'Elijah', 'IT', 39, 88000, 'Brighton'),
(17, 'Charlotte', 'Finance', 34, 76000, 'Leicester'),
(18, 'Henry', 'HR', 42, 59000, 'York'),
(19, 'Harper', 'Marketing', 23, 47000, 'Aberdeen'),
(20, 'Benjamin', 'Sales', 37, 70000, 'Coventry');
select * from employees;
select name, salary from employees;
select name from employees where salary > 70000;
select * from employees where department = 'IT';
select name, salary from employees where city <> 'London';
select * from employees where age >= 30;
select distinct department from employees;
select name, salary/12 as monthly_salary from employees;
select name, salary*1.1 as incremented_salary from employees;


-- HOMEWORK:
-- Display all employee records.
-- Display only employee names and departments.
-- Display all unique cities.
-- Display employees earning exactly 75,000.
-- Display employees younger than 28
-- Level 2 — Application
-- 6. Display the names and departments of employees earning at least 60,000.
-- 7. Display all unique departments of employees living in London.
-- 8. Display the names of employees who do not work in IT.
-- 9. Display the names and annual bonuses of all employees, assuming the bonus is 15% of their salary.
-- 10. Display all unique combinations of department and salary.

-- Question 11

-- A company wants to identify employees eligible for a salary revision. Every employee earning strictly less than 60,000 will receive a 20% increment.

-- Write a query to display the following columns in the given order.

-- employee_id
-- name
-- salary
-- revised_salary
-- Question 12

-- A company wants to identify the different cities where its high-earning employees reside.

-- Write a query to display the unique cities of employees earning at least 75,000. The output column must be named employee_city.