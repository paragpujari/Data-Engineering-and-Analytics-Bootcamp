--------------------------------------------------------------DISTINCT-------------------------------------------------------------------
---1.	Write a SQL query to display all unique department names from the Employees table
SELECT DISTINCT department AS Unique_departments FROM Employees
---2.	Write a SQL query to display all unique cities where employees are located
SELECT DISTINCT city AS Unique_cities FROM Employees
---3.	Write a SQL query to retrieve all unique product categories from the Products table
SELECT DISTINCT category AS Unique_product_category FROM products
---4.	Write a SQL query to display unique combinations of department and city from the Employees table
SELECT DISTINCT department,city FROM Employees
---5.	Write a SQL query to display unique combinations of customer_id and order_date from the Orders table
SELECT DISTINCT customer_id, order_date FROM orders
---6.	Write a SQL query to retrieve unique combinations of payment_mode and payment_status from the Payments1 table
SELECT DISTINCT payment_mode, payment_status FROM Payments1
---7.	Write a SQL query to display all unique employee salaries from the Employees table, including the NULL value if present
SELECT DISTINCT salary AS Unique_employee_salary FROM Employees
---8.	Write a SQL query to identify all unique combinations of product category and price from the Products table
SELECT DISTINCT category,price FROM products
---9.	A company wants to identify all cities from which its customers have placed orders. Write a SQL query to display unique customer cities using the Customers and Orders tables
SELECT DISTINCT c.city AS Unique_customer_city
FROM customers c
INNER JOIN orders o
ON   c.customer_id = o.customer_id
---10.	The finance team wants to identify all distinct payment modes used for successfully completed payments. Write a SQL query to display unique payment modes from the Payments1 table
SELECT DISTINCT payment_mode AS Unique_payment_mode FROM Payments1 WHERE payment_status = 'Success'

--------------------------------------------Company Oriented Preparation--------------------------------------------------------------------------
---1.	Write a SQL query to retrieve all unique department names from the Employees table
SELECT DISTINCT department AS Unique_department_names FROM Employees
---2.	Write a SQL query to display all unique cities where employees are located
SELECT DISTINCT city AS Unique_cities FROM Employees
---3.	Write a SQL query to retrieve all unique product categories from the Products table
SELECT DISTINCT category AS Unique_product_category FROM products
---4.	Write a SQL query to retrieve unique combinations of department and city from the Employees table
SELECT DISTINCT department,city FROM Employees
---5.	Write a SQL query to display all unique combinations of customer_id and order_date from the Orders table
SELECT DISTINCT customer_id, order_date FROM orders
---6.	Write a SQL query to retrieve unique combinations of payment_mode and payment_status from the Payments1 table
SELECT DISTINCT payment_mode, payment_status FROM Payments1
---7.	Write a SQL query to identify all distinct salary values available in the Employees table, including NULL if present
SELECT DISTINCT salary AS Unique_salary FROM Employees ORDER BY 1
---8.	Write a SQL query to retrieve unique combinations of customer_id and order_amount from the Orders table. Ensure that duplicate combinations appear only once
SELECT DISTINCT customer_id, order_amount FROM orders
---9.	An organization wants to identify all unique employee locations and departments for its workforce analysis. Write a SQL query to retrieve distinct combinations of city and department from the Employees table
SELECT DISTINCT city, department FROM Employees
---10.	An e-commerce company wants to identify all unique payment methods and their corresponding payment statuses for its payment analysis. Write a SQL query using DISTINCT on the Payments1 table
SELECT DISTINCT payment_mode, payment_status FROM Payments1