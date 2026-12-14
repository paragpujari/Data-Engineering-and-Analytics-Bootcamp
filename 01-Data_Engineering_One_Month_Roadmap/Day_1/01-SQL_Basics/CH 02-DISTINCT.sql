--------------------------------------------------------DISTINCT------------------------------------------------------------------------------------------
---1.	Write a SQL query to retrieve all unique department names from the Employees table
SELECT DISTINCT department AS Unique_department FROM Employees WHERE department IS NOT NULL ORDER BY 1
---2.	Write a SQL query to find all unique cities where employees are located
SELECT DISTINCT city AS Unique_cities FROM Employees WHERE city IS NOT NULL ORDER BY 1
---3.	Write a SQL query to retrieve all unique employee statuses from the Employees table
SELECT DISTINCT status AS Unique_employee_status FROM Employees WHERE status IS NOT NULL ORDER BY 1
---4.	Write a SQL query to find all unique product categories available in the Products table
SELECT DISTINCT category AS Unique_product_category FROM products WHERE category IS NOT NULL ORDER BY 1
---5.	Write a SQL query to retrieve all unique payment modes used in the Payments1 table
SELECT DISTINCT payment_mode AS Unique_payment_modes FROM Payments1 WHERE payment_mode IS NOT NULL ORDER BY 1
---6.	Write a SQL query to find all unique combinations of employee departments and cities from the Employees table
SELECT DISTINCT department,city FROM Employees
---7.	Write a SQL query to retrieve unique combinations of employee department, status and city
SELECT DISTINCT department,status,city FROM Employees
---8.	Write a SQL query to find the unique customer IDs who have placed orders in the Orders table
SELECT DISTINCT customer_id AS Unique_customer_id FROM orders WHERE customer_id IS NOT NULL ORDER BY 1
---9.	Write a SQL query to retrieve unique combinations of customer IDs and order amounts from the Orders table
SELECT DISTINCT customer_id,order_amount FROM orders ORDER BY 1
---10.	Write a SQL query to identify unique combinations of payment modes and payment statuses from the Payments1 table
SELECT DISTINCT payment_mode,payment_status FROM Payments1 ORDER BY 1
---11.	Your HR team wants to identify all distinct locations from which employees are currently registered. Write a query to retrieve unique employee cities
SELECT DISTINCT city AS Unique_employee_city FROM Employees WHERE city IS NOT NULL ORDER BY 1
---12.	Your business team wants to identify all cities in which customers are located to understand its geographical customer reach. Write a query to retrieve distinct customer cities
SELECT DISTINCT city AS Unique_city FROM customers WHERE city IS NOT NULL ORDER BY 1
---13.	Your e-commerce team wants to identify the different product categories available in its inventory without displaying duplicate categories. Write a query to retrieve distinct product categories
SELECT DISTINCT category AS Unique_category FROM products WHERE category IS NOT NULL ORDER BY 1
---14.	Your finance team wants to understand which unique payment modes have been used across all transactions, irrespective of how many times each mode appears. Write a query to retrieve distinct payment modes
SELECT DISTINCT payment_mode AS Unique_payment_mode FROM Payments1 ORDER BY 1
---15.	During an HR data audit, the team wants to identify unique combinations of department, salary and employee status to understand the different employee data profiles present in the system. Write a query to retrieve these distinct combinations
SELECT DISTINCT department,salary,status FROM Employees ORDER BY 1