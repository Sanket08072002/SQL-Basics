##*/ Q.1 Ans :
create database company_db;
use company_db;
create table employees
( employee_id int primary key,
first_name varchar(50),
last_name varchar(50),
department varchar(50),
salary int,
hire_data date);

##*/Q.2 Inset Data into Employee table.

insert into employees
(employee_id, first_name, last_name, department, salary, hire_data)
values
('101', 'Amit', 'Sharma', 'HR', 50000, '2020-01-15'),
('102', 'Riya', 'Kapoor', 'Sales', 75000, '2019-03-22'),
('103', 'Raj', 'Mehta', 'IT', 90000, '2018-07-11'),
('104', 'Neha', 'Verma', 'IT', 85000, '2021-09-01'),
('105', 'Arjun', 'Singh', 'Finance', 85000, '2022-02-10');

ALTER TABLE employees
RENAME COLUMN hire_data TO hire_date;

select * from employees;

## Q.3. Display all employees records sorted by salary(lowest to highest).
#Ans : 
Select * from employees
order by salary asc;

##Q.4. Show Employees sorted by department (A-Z) and salary (High to low).
#Ans :
select * from employees
order by department asc, salary desc;

##Q.5. List all employees in the IT department, Ordered by hire date (newest first).
#Ans : 

SELECT * FROM employees
WHERE department = 'IT'
ORDER BY hire_date DESC;

##Q.6. Create and populate a sales table.
#Ans: 
Create table Sales
(Sale_id int,
Customer_name varchar(50),
Amount int,
Sales_date date);

insert into Sales
(sale_id, customer_name, amount, sales_date)
values
(1, 'Aditi', 1500, '2024-08-01'),
(2,'Rohan', 2200, '2024-08-03'),
(3, 'Aditi', 3500, '2024-09-05'),
(4, 'Meena', 2700, '2024-09-15'),
(5, 'Rohan', 4500, '2024-09-25');

##Q.7. Display All sales records sorted by amount ( highest to lowest).
# Ans : 

Select * from sales
order by amount desc;

## Q.8. Show all sales made by customer "Aditi".
#Ans : 

Select * from Sales
WHERE customer_name = 'Aditi';

/*
Q.9. What is the difference between a Primary key and foreign key ?
Ans : 
A (Primary Key is used to uniquely identify each record in a table. 
It does not allow duplicate or NULL values and ensures entity integrity.
Each table can have only one primary key 
Where A Foreign Key is used to establish a relationship between two tables. 
It refers to the primary key of another table and helps maintain referential integrity. 
Foreign key valus can be duplicated and may contain NULL value)
/*
 /*
Q10. What Are Constraints in SQL and Why Are They Used?
*/
-- Constraints are rules applied on table columns to maintain data accuracy and integrity.
-- Examples: PRIMARY KEY, UNIQUE, NOT NULL, CHECK, FOREIGN KEY.  
/* Constraints are used in SQL to control the data that can be inserted, updated, or deleted in a table. 
They help maintain data accuracy, consistency, and integrity in a database
/*



