/* Q1. Create a New Database and  Table for Employees*/

create database company_db;
use company_db;

create table employees (
employee_id int,
first_name varchar (50),
last_name varchar (50) ,
department varchar (50),
salary int, 
hire_date date );

/*Q2. Insert Data into Employees Table*/
insert into employees( employee_id, first_name, last_name, department, salary, hire_date)
values
(101, 'amit', 'sharma', 'HR', 50000, '2020-01-15'),
(102, 'riya', 'kapoor', 'sales', 75000, '2019-03-22'),
(103, 'raj', 'mehta', 'IT', 90000, '2018-07-11'),
(104, 'Neha', 'verma', 'IT', 85000, '2021-09-01'),
(105, 'arjun', 'singh', 'finance', 60000, '2022-02-10');

/*Q3. Display All Employee Records Sorted by Salary (Lowest to Highest)*/
select salary
from employees
order by salary ;

/*Q4. Show Employees Sorted by Department (A–Z) and Salary (High → Low)*/

select *
from employees
order by department asc, salary desc;

/*Q5. List All Employees in the IT Department, Ordered by Hire Date (Newest First)*/
SELECT *
FROM employees
WHERE department = 'IT'
ORDER BY hire_date DESC;

/*Q6. Create and Populate a Sales Table*/
create table sales (
sale_id int,
customer_name varchar (50),
amount int,
sale_date date);



insert into sales ( sale_id, customer_name, amount, sale_date)
values
(1, 'aditi', 1500, '2024-08-01'),
(2, 'rohan', 2200, '2024-08-03'),
(3, 'aditi', 3500, '2024-09-05'),
(4, 'meena', 2700, '2024-09-15'),
(5, 'rohan', 4500, '2024-09-25');

/*Q7. Display All Sales Records Sorted by Amount (Highest → Lowest)*/
select * from sales;

select *
from sales
order by  amount desc;


/*Q8. Show All Sales Made by Customer “Aditi”*/
select*
from sales
where customer_name = 'aditi' ;

/* answer- 9 Primary Key:

Uniquely identifies each record in a table.

Cannot contain duplicate values.

Cannot be NULL.

There is only one primary key per table.

Ensures entity integrity.

Foreign Key:

A column (or set of columns) that refers to the primary key of another table.

Can contain duplicate values.

Can be NULL (unless restricted).

A table can have multiple foreign keys.

Maintains relationships between tables.

Ensures referential integrity.*/


/* answer- 10 Constraints are rules applied to table columns to control what data can be stored in them. 
They help maintain data accuracy, consistency, and integrity in a database.
uses-
Maintain data integrity

Prevent incorrect or duplicate data

Enforce relationships between tables

Improve database reliability

Reduce errors during data entry */
