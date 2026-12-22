--------------------------------------------------------TOP-------------------------------------------------------------------------------
---1.	Write a SQL query to display the TOP 5 records from the Employees table
SELECT TOP 5 * FROM Employees
---2.	Write a SQL query to retrieve the TOP 3 highest-paid employees from the Employees table
SELECT TOP 3 * FROM Employees ORDER BY salary DESC
---3.	Write a SQL query to display the TOP 5 customers from the Customers table
SELECT TOP 5 * FROM customers
---4.	Write a SQL query to retrieve the TOP 3 lowest-paid employees from the Employees table
SELECT TOP 3 * FROM Employees ORDER BY salary ASC
---5.	Write a SQL query to display the TOP 5 most expensive products from the Products table
SELECT TOP 5 * FROM products ORDER BY price DESC
---6.	Write a SQL query to retrieve the TOP 10 highest-value orders from the Orders table
SELECT TOP 10 * FROM orders ORDER BY order_amount DESC
---7.	An organization wants to identify its highest-paid employees. Write a SQL query to retrieve the TOP 5 employees with the highest salaries, including all employees tied at the fifth position
SELECT TOP 5 WITH TIES * FROM Employees ORDER BY salary DESC
---8.	Write a SQL query to retrieve the TOP 20 PERCENT of employees based on their salary, starting with the highest-paid employees
SELECT TOP 20 PERCENT * FROM Employees ORDER BY salary DESC
---9.	An e-commerce company wants to identify its top 5 highest-value orders for business performance analysis. Write a SQL query to retrieve the TOP 5 orders based on order amount, including all orders tied at the fifth position
SELECT TOP 5 WITH TIES * FROM orders ORDER BY order_amount DESC
---10.	The HR department wants to shortlist the top 3 highest-paid employees for a management recognition program. Write a SQL query to retrieve the TOP 3 employees based on salary, ensuring that employees with the same salary as the third employee are also included
SELECT TOP 3 WITH TIES * FROM Employees ORDER BY salary DESC