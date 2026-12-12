-----------------------------------------------------------DISTINCT------------------------------------------------------------------------------------
---1.	Retrieve all unique employee departments
SELECT DISTINCT department AS Unique_department FROM Employees ORDER BY 1
---2.	Display all unique cities from the Employees table
SELECT DISTINCT city AS Unique_city FROM Employees ORDER BY 1
---3.	Find all unique product categories
SELECT DISTINCT category AS Unique_category  FROM products ORDER BY 1
---4.	Retrieve all unique payment modes from Payments1
SELECT DISTINCT payment_mode AS Unique_payment_modes FROM Payments1 ORDER BY 1
---5. Find unique combinations of employee department and city
SELECT DISTINCT department,city FROM Employees 
---6. Retrieve unique combinations of customer ID and order date from the Orders table
SELECT DISTINCT customer_id,order_date FROM orders
---7. Display unique combinations of product category and price
SELECT DISTINCT category,price FROM products
---8. Find all distinct employee statuses for employees belonging to IT
SELECT DISTINCT status AS Unique_status FROM Employees WHERE department IN ('IT')
---9.   Identify all unique cities where employees currently work, excluding NULL cities
SELECT DISTINCT city AS Unique_cities FROM Employees WHERE city IS NOT NULL ORDER BY 1
---10.  Retrieve unique combinations of payment mode and payment status to identify the different payment methods and their outcomes
SELECT DISTINCT payment_mode,payment_status FROM Payments1