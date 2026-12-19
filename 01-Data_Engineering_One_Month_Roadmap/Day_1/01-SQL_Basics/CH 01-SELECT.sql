------------------------------------------------------SELECT-----------------------------------------------------------------------------------------
---1.	Write a SQL query to retrieve all columns and all records from the Employees table
SELECT * FROM Employees
---2.	Write a SQL query to display only the employee name, department, salary, and city of all employees
SELECT emp_name, department, salary, city FROM Employees
---3.	Write a SQL query to display customer ID and customer name from the Customers table
SELECT customer_id, customer_name FROM customers
---4.	Write a SQL query to display all unique department names available in the Employees table
SELECT DISTINCT department AS Unique_department FROM Employees WHERE department IS NOT NULL
---5.	Write a SQL query to display employee ID, employee name, salary, and hire date from the Employees table, excluding the email and other columns
SELECT emp_id, emp_name,salary,Hire_Date FROM  Employees
---6.	Write a SQL query to display order ID, customer ID, order date, and order amount from the Orders table
SELECT order_id, customer_id, order_date, order_amount FROM orders
---7.	Write a SQL query to display product name, category, and price from the Products table
SELECT product_name,category,price FROM products
---8.	Your HR team needs an employee master report. Write a SQL query to retrieve employee ID, employee name, department, salary, city, hire date, and employment status from the Employees table
SELECT emp_id, emp_name, department,salary,city,Hire_Date,status AS [employment_status] FROM Employees
---9.	Your sales team needs a complete order dataset for reporting. Write a SQL query to retrieve order ID, customer ID, order date, and order amount from the Orders table
SELECT order_id,customer_id,order_date,order_amount FROM orders
---10.	Your finance team needs a payment transaction report. Write a SQL query to retrieve payment ID, order ID, payment mode, and payment status from the Payments1 table.
SELECT payment_id, order_id, payment_mode, payment_status FROM Payments1