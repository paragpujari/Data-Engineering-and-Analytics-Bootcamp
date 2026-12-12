----------------------------------------------------TOP------------------------------------------------------------------------------------
---1.	Retrieve the top 5 highest-paid employees
SELECT TOP 5 WITH TIES* FROM Employees ORDER BY salary DESC
---2.   Display the top 3 most expensive products
SELECT TOP 3 * FROM products ORDER BY price DESC
---3.   Retrieve the first 5 customers alphabetically by customer name
SELECT TOP 5 * FROM customers ORDER BY customer_name ASC
---4.   Find the 5 most recent employee records based on hire date
SELECT TOP 5 WITH TIES * FROM Employees ORDER BY Hire_Date DESC
---5.	Retrieve the top 3 highest-paid employees from the IT department
SELECT TOP 3 * FROM Employees WHERE department = 'IT' ORDER BY salary DESC
---6.	Display the top 5 orders with the highest order amounts
SELECT TOP 5 * FROM orders ORDER BY order_amount DESC
---7.	Retrieve the top 3 most expensive Electronics products
SELECT TOP 3 WITH TIES * FROM products WHERE category IN ('Electronics') ORDER BY price DESC
---8.	Find the top 5 orders with the lowest positive order amounts
SELECT TOP 5 WITH TIES * FROM orders WHERE (order_amount >0) ORDER BY order_amount
---9.	Retrieve the top 2 highest-paid Active employees from each city is NOT required; instead, retrieve the top 2 highest-paid Active employees across the entire company
SELECT TOP 2 * FROM Employees WHERE status IN ('Active') ORDER BY salary DESC
---10.	Retrieve the top 3 most recent successful payment records based on their order IDs, using the Payments1 table
SELECT TOP 3 WITH TIES * FROM Payments1 WHERE payment_status = 'Success' ORDER BY order_id DESC