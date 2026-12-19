-------------------------------------------------------------DISTINCT----------------------------------------------------------------------------------------
---1.	Write a SQL query to display all unique department names from the Employees table
SELECT DISTINCT department AS Unique_departments FROM Employees
---2.	Write a SQL query to retrieve all distinct cities where employees are located
SELECT DISTINCT city AS Unique_city FROM Employees
---3.	Write a SQL query to display all unique cities from the Customers table
SELECT DISTINCT city AS Unique_city FROM customers
---4.	Write a SQL query to retrieve all distinct product categories available in the Products table
SELECT DISTINCT category AS Unique_product_category FROM products
---5.	Write a SQL query to display all unique payment modes available in the Payments1 table
SELECT DISTINCT payment_mode AS Unique_payment_mode FROM Payments1
---6.	Write a SQL query to retrieve all distinct customer IDs from the Orders table
SELECT DISTINCT customer_id AS Uniqu_customer_id FROM orders
---7.	Write a SQL query to display unique combinations of employee department and status from the Employees table
SELECT DISTINCT department,status FROM Employees
---8.	Your marketing team wants to identify the different geographical locations represented in the customer database. Write a SQL query to retrieve all unique customer cities from the Customers table.
SELECT DISTINCT city AS Unique_customer_city FROM customers
---9.	Your sales team wants to identify all unique dates on which orders were placed. Write a SQL query to retrieve distinct order dates from the Orders table.
SELECT DISTINCT order_date AS Unique_order_dates FROM orders
---10.	Your finance team wants to understand the different payment status and payment mode combinations used in transactions. Write a SQL query to retrieve all unique combinations of payment_mode and payment_status from the Payments1 table.
SELECT DISTINCT payment_mode, payment_status FROM Payments1