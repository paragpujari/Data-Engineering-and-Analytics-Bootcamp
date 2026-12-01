-------------------------------------------------------DISTINCT-----------------------------------------------------------------------------------------
---1.	Retrieve all unique department names from the Employees table
SELECT DISTINCT department AS Unique_departments FROM Employees
---2.	Retrieve all unique cities where employees are working
SELECT DISTINCT city AS Unique_city FROM Employees
---3.	Retrieve all unique product categories from the Products table
SELECT DISTINCT category AS Unique_product_category FROM products
---4.	Retrieve all unique combinations of department and city from the Employees table
SELECT DISTINCT department,city  FROM Employees
---5.	Retrieve all unique customer cities from the Customers table
SELECT DISTINCT city AS Unique_customer_cities FROM customers
---6.	Retrieve all unique payment modes from the Payments1 table
SELECT DISTINCT payment_mode AS Unique_payment_modes FROM Payments1
---7.	Retrieve all unique combinations of payment mode and payment status from the Payments1 table
SELECT DISTINCT payment_mode, payment_status FROM Payments1
---8.	The marketing team wants to identify all unique cities from which customers have registered. Retrieve distinct customer cities
SELECT DISTINCT city as Unique_customer_cities FROM customers
---9.	The HR team wants to identify unique combinations of employee department, city, and employment status
SELECT DISTINCT department,city,status FROM Employees
---10.	The finance team wants to identify all unique combinations of payment modes and statuses to understand the different payment methods and their processing states
SELECT DISTINCT payment_mode, payment_status FROM Payments1