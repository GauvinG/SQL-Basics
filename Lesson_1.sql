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
select * FROM employees;
-- Display only employee names and departments.
select name, department from employees;
-- Display all unique cities.
select distinct city from employees;
-- Display employees earning exactly 75,000.
select * from employees where salary = 75000;
-- Display employees younger than 28
select * from employees where age < 28;
-- Level 2 — Application
-- 6. Display the names and departments of employees earning at least 60,000.
select name, department from employees where salary >= 60000;
-- 7. Display all unique departments of employees living in London.
select distinct department from employees where city = "london";
-- 8. Display the names of employees who do not work in IT.
select name from employees where department <> "IT";
-- 9. Display the names and annual bonuses of all employees, assuming the bonus is 15% of their salary.

insert into employees VALUES
(21, 'Elijah', 'IT', 39, 75000, 'Brighton');

select name, salary*0.15 as annual_bonus from employees;
-- 10. Display all unique combinations of department and salary.
select distinct department, salary from employees;
-- Question 11

-- A company wants to identify employees eligible for a salary revision. Every employee earning strictly less than 60,000 will receive a 20% increment.

-- Write a query to display the following columns in the given order.

-- employee_id
-- name
-- salary
-- revised_salary

select employee_ID, name, salary, salary*1.2 as incremented_salary from employees where salary < 60000;

-- Question 12
-- A company wants to identify the different cities where its high-earning employees reside.

-- Write a query to display the unique cities of employees earning at least 75,000. The output column must be named employee_city.

select distinct city as employee_city from employees where salary >= 75000;



select * from employees where department = 'IT' and city = 'London' and salary = 75000;
select * from employees where department = 'IT' or department = 'HR';
select * from employees where department = 'IT' or department = 'HR' and salary > 60000;
select * from employees where not department = 'IT';
select * from employees where city in ('London','Paris','Berlin');
select * from employees where salary not between 50000 and 70000;
select * from employees where name like 'A%'; -- % symbol is used for 0 or more characters.
select * from employees where name like 'A____'; -- _ symbol means 1 character
select * from employees where name like '%a';
select * from employees where name like '%el%';
select * from employees where name like '_o%';
select * from employees where name like '____';

INSERT INTO employees VALUES
(22, 'Sophia', 'IT', 26, 65000, NULL),
(23, 'Daniel', NULL, 29, 70000, 'London'),
(24, 'Olivia', 'HR', 24, NULL, 'Paris');

select * from employees where age is NULL;

-- HOMEWORK:
-- Question 1 — Employee eligibility
-- A company is selecting employees for a training programme.

-- Employees must satisfy all the following conditions.
-- - Work in IT or Finance.
-- - Be between 25 and 32 years old, inclusive.
-- - Earn at least 75,000.
-- Display their names, departments and salaries.
-- Question 2 — Employee relocation
-- A company is offering relocation assistance to employees who live outside London and Paris and earn less than 80,000.

-- Exclude employees whose city is unknown.

-- Display their employee ID, name and city.
-- Question 3 — Employee directory
-- Retrieve the unique cities of employees whose names start with A, E, I, O or U.

-- Exclude missing cities.
-- Question 4 — Missing information
-- The HR department wants to identify incomplete employee records.

-- Display all employees who have a missing salary, department or city.
-- Question 5 — Salary revision
-- Employees working in HR or Marketing who earn between 40,000 and 55,000, inclusive, will receive a 15% salary increment.

-- Display the following columns.
-- - name
-- - department
-- - current_salary
-- - revised_salary