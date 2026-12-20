--------------------------------------------------------------DISTINCT-----------------------------------------------------------------------------
---1.	Write a SQL query to retrieve all unique department names from the Employees table
SELECT DISTINCT department AS Unique_department FROM Employees
---2.	Write a SQL query to retrieve all unique cities from the Employees table
SELECT DISTINCT city AS Unique_city FROM Employees
---3.	Write a SQL query to retrieve all unique customer cities from the Customers table
SELECT DISTINCT city AS Unique_customer_city FROM customers
---4.	Write a SQL query to retrieve all unique product categories from the Products table
SELECT DISTINCT category AS Unique_product_category FROM products
---5.	Write a SQL query to retrieve all unique employment statuses from the Employees table
SELECT DISTINCT status AS Unique_employment_status FROM Employees
---6.	Write a SQL query to retrieve all unique payment modes from the Payments1 table
SELECT DISTINCT payment_mode AS Unique_payment_mode FROM Payments1
---7.	Write a SQL query to retrieve all unique payment statuses from the Payments1 table
SELECT DISTINCT payment_status AS Unique_payment_status FROM Payments1
---8.	An HR team wants to identify all distinct combinations of employee departments and cities. Write a SQL query to display unique department and city combinations from the Employees table
SELECT DISTINCT department,city FROM Employees
---9.	An e-commerce company wants to identify the different customer IDs that have placed orders. Write a SQL query to retrieve unique customer IDs from the Orders table
SELECT DISTINCT customer_id AS Unique_customer_id FROM orders
---10.	A finance team wants to identify all distinct combinations of payment modes and payment statuses for transaction analysis. Write a SQL query to retrieve unique payment mode and payment status combinations from the Payments1 table
SELECT DISTINCT payment_mode, payment_status FROM Payments1