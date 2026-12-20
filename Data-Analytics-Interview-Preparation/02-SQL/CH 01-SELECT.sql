-----------------------------------------------------------SELECT------------------------------------------------------------------------------
---1.	Write a SQL query to retrieve the employee ID, employee name, department, salary and city of all employees from the Employees table
SELECT emp_id, emp_name,department,salary,city FROM Employees
---2.	Write a SQL query to retrieve the customer ID, customer name and city of all customers from the Customers table
SELECT customer_id,customer_name,city FROM customers
---3.	Write a SQL query to retrieve the product ID, product name, category and price of all products from the Products table
SELECT product_id,product_name,category,price FROM products
---4.	Write a SQL query to retrieve the order ID, customer ID, order date and order amount of all orders from the Orders table
SELECT order_id, customer_id,order_date,order_amount FROM orders
---5.	Write a SQL query to retrieve all columns from the Employees table, displaying only the first 5 records
SELECT TOP 5 * FROM Employees
---6.	Write a SQL query to retrieve employee names, salaries and hire dates from the Employees table, displaying only these three columns
SELECT emp_name,salary,Hire_Date FROM Employees
---7.	Write a SQL query to retrieve payment ID, order ID, payment mode and payment status from the Payments1 table
SELECT payment_id,order_id,payment_mode,payment_status FROM Payments1
---8.	A company wants to generate an employee directory. Write a SQL query to display employee ID, employee name, email address, city and employment status
SELECT emp_id,emp_name,email,city,status FROM Employees
---9.	An e-commerce company wants to generate a product catalogue. Write a SQL query to display product ID, product name, category and price for all available products.
SELECT product_id,product_name,category,price FROM products
---10.	A business wants to review its order transaction records. Write a SQL query to display order ID, customer ID, order date and order amount for all transactions
SELECT order_id,customer_id,order_date,order_amount FROM orders