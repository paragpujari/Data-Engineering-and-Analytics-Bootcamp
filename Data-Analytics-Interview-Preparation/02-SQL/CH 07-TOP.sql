-----------------------------------------------------------------TOP------------------------------------------------------------------------------------
---1.	Write a SQL query to retrieve the top 5 highest-paid employees from the Employees table
SELECT TOP 5 * FROM Employees ORDER BY salary DESC
---2.	Write a SQL query to retrieve the top 3 lowest-paid employees from the Employees table
SELECT  TOP 3 * FROM Employees ORDER BY salary ASC
---3.	Write a SQL query to display the top 5 most recently hired employees based on Hire_Date
SELECT TOP 5 * FROM Employees ORDER BY Hire_Date DESC
---4.	Write a SQL query to retrieve the top 3 customers from the Customers table in alphabetical order of customer_name
SELECT TOP 3 * FROM customers ORDER BY customer_name ASC
---5.	Write a SQL query to retrieve the top 3 highest-paid employees working in the IT department
SELECT TOP 3 * FROM Employees WHERE department IN ('IT') ORDER BY salary DESC
---6.	Write a SQL query to retrieve the top 5 highest-value orders from the Orders table
SELECT TOP 5 * FROM orders ORDER BY order_amount DESC
---7.	Write a SQL query to display the top 3 customers who have placed orders with the highest order amounts
SELECT TOP 3 c.customer_name , SUM(o.order_amount) AS Total_order_amount
FROM  customers c
INNER JOIN orders o
ON   c.customer_id = o.customer_id
GROUP BY c.customer_name
ORDER BY 2 DESC
---8.	Write a SQL query to retrieve the top 2 most expensive products from the Products table in each category
;with cte as(
SELECT DENSE_RANK()OVER(PARTITION BY category ORDER BY price DESC) as ranks,* FROM Products 
)
SELECT * FROM cte WHERE ranks in (1,2)
---9.  Write a SQL query to retrieve the top 3 highest-paid employees, including all employees who have the same salary as the third-highest employee
SELECT TOP 3 WITH TIES * FROM Employees ORDER BY salary DESC
---10.	Write a SQL query to retrieve the top 10 percent of employees based on their salaries in descending order
SELECT TOP 10 PERCENT * FROM Employees ORDER BY salary DESC