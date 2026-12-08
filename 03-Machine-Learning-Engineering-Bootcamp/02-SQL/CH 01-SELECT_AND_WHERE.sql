USE SQL_Basics;
-------------------------------------------------------SELECT and WHERE-------------------------------------------------------------------
---1.	Write an SQL query to display all columns of employees who belong to the IT department
SELECT * FROM Employees WHERE department IN ('IT') order by salary
---2.	Write an SQL query to retrieve employee names, departments, and salaries of employees whose salary is greater than 100000
SELECT emp_name,department,salary FROM Employees WHERE salary > 100000 order by salary
---3.	Write an SQL query to retrieve all customer details of customers who belong to either Mumbai, Delhi, or Bangalore
SELECT * FROM customers WHERE city IN ('Mumbai','Delhi','Bangalore')
---4.	
/*
Write an SQL query to retrieve employees who:
- Belong to the IT department.
- Have a salary greater than 120000.
- Are located in Bangalore or Pune.
*/
SELECT * FROM Employees WHERE (department = 'IT') AND (salary > 120000) AND (city IN ('Bangalore','Pune')) ORDER BY salary
---5.	Write an SQL query to retrieve employees whose department, salary, or email information is missing (NULL)
SELECT * FROM Employees WHERE (department IS NULL) OR (salary IS NULL) OR (email IS NULL)
---6.	Write an SQL query to retrieve employees who were hired between 2023-01-01 and 2023-12-31
SELECT * FROM Employees WHERE Hire_Date BETWEEN '2023-01-01' AND '2023-12-31' ORDER BY Hire_Date
---7.	Write an SQL query to retrieve products belonging to the Electronics category whose price is between ₹5,000 and ₹60,000
SELECT * FROM products WHERE category IN ('Electronics') AND price BETWEEN 5000 AND 60000 ORDER BY price
---8.	
/*
An organization wants to identify active employees for an internal promotion program.

Write an SQL query to retrieve employees who:
- Have Active status.
- Have a salary greater than or equal to 100000.
- Belong to either the IT or Finance department.
*/
SELECT * FROM Employees WHERE (status = 'Active') AND (salary >= 100000) AND department IN ('IT','Finance') ORDER BY salary
---9.
/*
A finance team wants to identify potentially problematic customer orders.

Write an SQL query to retrieve orders that:
- Have an order amount less than or equal to zero.
- Were placed during June 2026
*/
SELECT * FROM orders WHERE (order_amount <= 0) AND (order_date BETWEEN '2026-06-01' AND '2026-06-30') ORDER BY order_date
---10.
/*
A payment monitoring team wants to identify transactions that require attention.

Write an SQL query to retrieve payment records where:
- Payment status is either Pending or Failed.
- Payment mode is not Cash
*/ 
SELECT * FROM Payments1 WHERE payment_status IN ('Pending','Failed') AND payment_mode <> ('Cash')