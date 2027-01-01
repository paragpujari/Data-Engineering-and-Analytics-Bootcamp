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

--------------------------------------------Company Oriented Preparation--------------------------------------------------------------------------
---1. Write a SQL query to retrieve the top 5 employees from the Employees table using the TOP statement
SELECT TOP 5 * FROM Employees ORDER BY SALARY DESC
---2. Write a SQL query to retrieve the top 3 highest-paid employees from the Employees table
SELECT TOP 3 * FROM Employees ORDER BY salary DESC
---3. Write a SQL query to retrieve the first 5 records from the Customers table using OFFSET-FETCH
SELECT * FROM customers ORDER BY customer_id OFFSET 0 ROWS FETCH NEXT 5 ROWS ONLY
---4. Write a SQL query to retrieve the top 20 percent of employees based on salary, from highest to lowest
SELECT TOP 20 PERCENT * FROM Employees ORDER BY salary DESC
---5. 
/*
	An application displays 5 customer records per page.

Write SQL queries using OFFSET-FETCH to retrieve:
- Page 1 – First 5 customers.
- Page 2 – Next 5 customers.
- Page 3 – Next 5 customers.
*/
SELECT * FROM customers ORDER BY 1 OFFSET 0 ROWS FETCH NEXT 5 ROWS ONLY
SELECT * FROM customers ORDER BY 1 OFFSET 5 ROWS FETCH NEXT 5 ROWS ONLY
SELECT * FROM customers ORDER BY 1 OFFSET 10 ROWS FETCH NEXT 5 ROWS ONLY
---6. Write a SQL query to retrieve the top 3 highest-paid employees. If multiple employees have the same salary as the third-highest employee, include all employees tied at that salary
SELECT TOP 3 WITH TIES * FROM Employees ORDER BY salary DESC
---7. Write a SQL query to retrieve the employee or employees earning the second-highest distinct salary using the TOP statement
SELECT TOP 1 * FROM Employees WHERE salary < (
SELECT MAX(salary) AS Maximum_salary FROM Employees
)ORDER BY salary DESC
---8. An organization wants to identify its 3 most recently hired employees. Write a SQL query to retrieve the latest 3 employees based on Hire_Date using the TOP statement
SELECT TOP 3 WITH TIES * FROM Employees ORDER BY Hire_Date DESC
---9. 
/*
   An e-commerce company wants to identify its top 5 customers based on the total order amount.

Using the Customers and Orders tables, write a SQL query to retrieve the top 5 customers with the highest total order amount using the TOP statement
*/
SELECT 
TOP 5 c.customer_name																,
SUM(o.order_amount)		AS		Total_order_amount
FROM customers c
LEFT JOIN Orders o
ON   c.customer_id = o.customer_id
GROUP BY c.customer_name
ORDER BY 2 DESC
---10. 
/*
		A payment company wants to display payment transactions in pages, with 4 records per page.

Using the Payments1 table, write SQL queries using OFFSET-FETCH to retrieve:
- Page 1 – First 4 payment records.
- Page 2 – Next 4 payment records.
- Page 3 – Next 4 payment records
*/

SELECT * FROM Payments1 ORDER BY 1 OFFSET 0 ROWS FETCH NEXT 4 ROWS ONLY
SELECT * FROM Payments1 ORDER BY 1 OFFSET 4 ROWS FETCH NEXT 4 ROWS ONLY
SELECT * FROM Payments1 ORDER BY 1 OFFSET 8 ROWS FETCH NEXT 4 ROWS ONLY