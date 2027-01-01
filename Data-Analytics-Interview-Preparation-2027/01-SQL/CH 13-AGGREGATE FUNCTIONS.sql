-----------------------------------------------------------AGGREGATE FUNCTIONS--------------------------------------------------------------------

---------------------------COUNT----------------------------------------------------------
---1.	Write a SQL query to count the total number of employees in the Employees table
SELECT COUNT(1) AS Total_employees FROM Employees
---2.	Write a SQL query to count the total number of customers in the Customers table
SELECT COUNT(1) AS Total_customers FROM customers
---3.	Write a SQL query to count the total number of orders in the Orders table
SELECT COUNT(1) AS Total_orders FROM orders
---4.	Write a SQL query to count the number of employees whose salary is NOT NULL
SELECT COUNT(1) AS Total_employees FROM Employees WHERE salary IS NOT NULL
---5.	Write a SQL query to count the number of employees whose department is NULL
SELECT COUNT(1) AS Total_employees FROM Employees WHERE department IS NULL
---6.	Write a SQL query to count the number of employees whose email address is available
SELECT COUNT(1) AS Total_employees FROM Employees WHERE email IS NOT NULL
---7.	Write a SQL query to count the number of employees who have a unique, non-NULL employee salary value
SELECT COUNT(1) AS Total_employees FROM Employees WHERE salary IN (
SELECT salary FROM  Employees WHERE salary IS NOT NULL GROUP BY salary HAVING COUNT(1)=1
)
---8.	Write a SQL query to count the number of orders where the order amount is greater than ₹1,000
SELECT COUNT(1) AS Total_orders FROM orders WHERE order_amount > 1000 
---9.	An HR department wants to know how many employees are currently Active. Write a SQL query to calculate the total number of active employees
SELECT COUNT(1) AS Total_active_employees FROM Employees WHERE status = 'Active'
---10.	A payment team wants to identify the total number of successful payments. Write a SQL query to count payments with Success status
SELECT COUNT(1) AS Total_successful_payments FROM Payments1 WHERE payment_status = 'Success'

--------------------------SUM-------------------------------------------------------------
---1.	Write a SQL query to calculate the total salary of all employees
SELECT SUM(salary) AS Total_salary FROM Employees
---2.	Write a SQL query to calculate the total order amount from the Orders table
SELECT SUM(order_amount) AS Total_order_amount FROM orders
---3.	Write a SQL query to calculate the total price of all products
SELECT SUM(price) AS Total_price FROM products
---4.	Write a SQL query to calculate the total salary of employees whose salary is NOT NULL
SELECT SUM(salary) AS Total_salary FROM Employees WHERE salary IS NOT NULL
---5.	Write a SQL query to calculate the total order amount for orders with a positive order amount
SELECT SUM(order_amount) AS Total_order_amount FROM orders WHERE order_amount > 0
---6.	Write a SQL query to calculate the total price of all products belonging to the Electronics category
SELECT SUM(price) AS Total_price FROM products WHERE category IN ('Electronics')
---7.	Write a SQL query to calculate the total order amount, including negative order amounts
SELECT SUM(order_amount) AS Total_order_amount FROM orders WHERE order_amount < 0 OR order_amount = 0 OR order_amount > 0
---8.	Write a SQL query to calculate the total salary of employees whose salary is greater than ₹1,00,000
SELECT SUM(salary) AS Total_salary FROM Employees WHERE salary > 100000
---9.	An e-commerce company wants to calculate its total revenue from all orders placed during June 2026. Write a SQL query to calculate the total order amount for June 2026
SELECT SUM(order_amount) AS Total_order_amount FROM orders WHERE order_date >= '2026-06-01' AND order_date < '2026-07-01'
---10.	The finance team wants to calculate the total amount received through successful payments. Write a SQL query to calculate the total order amount corresponding to successfully paid orders
SELECT SUM(o.order_amount) AS Total_order_amount
FROM orders o
INNER JOIN Payments1 p
ON   o.order_id = p.order_id
WHERE p.payment_status = 'Success'

-------------------------------------------------------AVERAGE--------------------------------------------------------------------------------------
---1.	Write a SQL query to calculate the average salary of all employees
SELECT AVG(salary) AS Average_salary FROM Employees
---2.	Write a SQL query to calculate the average order amount from the Orders table
SELECT AVG(order_amount) AS Average_order_amount FROM orders
---3.	Write a SQL query to calculate the average price of all products
SELECT AVG(price) AS Average_price FROM products
---4.	Write a SQL query to calculate the average salary of employees whose salary is NOT NULL
SELECT AVG(salary) AS Average_salary FROM Employees WHERE salary IS NOT NULL
---5.	Write a SQL query to calculate the average order amount for orders greater than ₹1,000
SELECT AVG(order_amount) AS Average_order_amount FROM orders WHERE order_amount > 1000
---6.	Write a SQL query to calculate the average price of products belonging to the Electronics category
SELECT AVG(price) AS Average_price FROM products WHERE category IN ('Electronics')
---7.	Write a SQL query to calculate the average order amount, including negative order amounts
SELECT AVG(order_amount) AS Average_order_amount FROM orders WHERE order_amount < 0 OR order_amount = 0 OR order_amount > 0
---8.	Write a SQL query to calculate the average salary of employees earning more than ₹80,000
SELECT AVG(salary) AS Average_salary FROM Employees WHERE salary > 80000
---9.	The HR department wants to identify the average salary of employees currently marked as Active. Write a SQL query to calculate it
SELECT AVG(salary) AS Average_salary FROM Employees WHERE status = 'Active'
---10.	An e-commerce company wants to calculate its average order value (AOV) for orders placed during June 2026. Write a SQL query to calculate the average order amount
SELECT AVG(order_amount) AS Average_order_amount FROM orders WHERE order_date >= '2026-06-01' AND order_date <= '2026-06-30'

-------------------------------------------------------MIN----------------------------------------------------------------------------------------
---1.	Write a SQL query to find the minimum salary among all employees
SELECT MIN(salary) AS Minimum_salary FROM Employees
---2.	Write a SQL query to find the minimum order amount in the Orders table
SELECT MIN(order_amount) AS Minimum_order_amount FROM orders
---3.	Write a SQL query to find the minimum product price in the Products table
SELECT MIN(price) AS Minimum_product_price FROM products
---4.	Write a SQL query to find the minimum salary among employees whose salary is NOT NULL
SELECT MIN(salary) AS Minimum_salary FROM Employees WHERE salary IS NOT NULL
---5.	Write a SQL query to find the minimum order amount among orders with a positive order amount
SELECT MIN(order_amount) AS Minimum_order_amount FROM orders WHERE order_amount > 0
---6.	Write a SQL query to find the minimum price of products belonging to the Electronics category
SELECT MIN(price) AS Minimum_price FROM products WHERE category IN ('Electronics')
---7.	Write a SQL query to find the minimum salary among employees earning more than ₹80,000
SELECT MIN(salary) AS Minimum_salary FROM Employees WHERE salary > 80000
---8.	Write a SQL query to find the earliest hire date among all employees
SELECT MIN(Hire_Date) AS Earliest_Hire_Date FROM Employees
---9.	The HR department wants to identify the lowest salary paid to an Active employee. Write a SQL query to find the minimum salary among Active employees
SELECT MIN(salary) AS Minimum_salary FROM Employees WHERE status = 'Active'
---10.	An e-commerce company wants to identify its smallest successful transaction. Write a SQL query to find the minimum order amount corresponding to successfully paid orders
SELECT MIN(o.order_amount) AS Minimum_order_amount
FROM orders o
INNER JOIN Payments1 p
ON  o.order_id = p.order_id
WHERE p.payment_status = 'Success'

-------------------------------------------------------MAX----------------------------------------------------------------------------------------
---1.	Write a SQL query to find the maximum salary among all employees
SELECT MAX(salary) AS Maximum_salary FROM Employees
---2.	Write a SQL query to find the maximum order amount in the Orders table
SELECT MAX(order_amount) AS Maximum_order_amount FROM orders
---3.	Write a SQL query to find the maximum product price in the Products table
SELECT MAX(price) AS Maximum_price FROM products
---4.	Write a SQL query to find the maximum salary among employees whose salary is NOT NULL
SELECT MAX(salary) AS Maximum_salary FROM Employees WHERE salary IS NOT NULL
---5.	Write a SQL query to find the maximum order amount among orders greater than ₹1,000
SELECT MAX(order_amount) AS Maximum_order_amount FROM orders WHERE order_amount > 1000
---6.	Write a SQL query to find the maximum price of products belonging to the Electronics category
SELECT MAX(price) AS Maximum_price FROM products WHERE category IN ('Electronics')
---7.	Write a SQL query to find the maximum salary among employees earning less than ₹1,50,000
SELECT MAX(salary) AS Maximum_salary FROM Employees WHERE salary < 150000
---8.	Write a SQL query to find the latest hire date among all employees
SELECT MAX(Hire_Date) AS Latest_Hire_Date FROM Employees
---9.	The HR department wants to identify the highest salary paid to an Active employee. Write a SQL query to find the maximum salary among Active employees
SELECT MAX(salary) AS Maximum_salary FROM Employees WHERE status = 'Active'
---10.	An e-commerce company wants to identify its largest successful transaction. Write a SQL query to find the maximum order amount corresponding to successfully paid orders
SELECT MAX(o.order_amount) AS Maximum_order_amount
FROM orders o
INNER JOIN Payments1 p
ON   o.order_id = p.order_id
WHERE p.payment_status = 'Success'


--------------------------------------------Company Oriented Preparation--------------------------------------------------------------------------
---11. Write a SQL query to count the total number of employees who have a salary greater than ₹1,00,000
SELECT COUNT(1) AS Total_employees FROM Employees WHERE salary > 100000
---12. Write a SQL query to calculate the total salary of employees belonging to the IT department
SELECT SUM(salary) AS Total_salary FROM Employees WHERE department IN ('IT')
---13. Write a SQL query to calculate the average price of products whose price is between ₹1,000 and ₹10,000
SELECT AVG(price) AS Average_product_price FROM products WHERE price BETWEEN 1000 AND 10000
---14. Write a SQL query to count the number of distinct salary values available in the Employees table. Do not count NULL salary values
SELECT COUNT(DISTINCT salary) AS Total_salary_values FROM Employees WHERE salary IS NOT NULL
---15. Write a SQL query to calculate the total order amount for customer ID 101, considering all their orders, including negative order amounts
SELECT SUM(order_amount) AS Total_order_amount FROM orders WHERE customer_id IN (101) 
---16. The HR department wants to calculate the average salary of Active employees whose salary is greater than ₹60,000. Write a SQL query to calculate the average salary.
SELECT AVG(salary) AS Average_salary FROM Employees WHERE status = 'Active' AND salary > 60000
---17. Write a SQL query to identify the second-lowest distinct product price from the Products table using aggregate functions
SELECT MIN(price) FROM products WHERE price >(
SELECT MIN(DISTINCT price) AS Minimum_price  FROM  Products WHERE price IS NOT NULL
)
---18. Write a SQL query to find the second-highest distinct salary from the Employees table using aggregate functions
SELECT MAX(salary) as Second_highest_salary FROM Employees WHERE salary < (
SELECT MAX(salary) as Highest_salary FROM Employees WHERE salary IS NOT NULL
)
---19. An e-commerce company wants to calculate its total revenue for July 2026. Write a SQL query to calculate the total order amount for July 2026, excluding negative order amounts
SELECT SUM(order_amount) AS Total_order_amount
FROM orders 
WHERE order_date >= '2026-07-01' AND order_date < '2026-08-01'  
AND order_amount > 0
---20. 
/*
	The finance department wants to evaluate payment performance.

Using the Payments1 table, write a SQL query to calculate:
- Total number of payment records.
- Total successful payments.
- Total pending payments.
- Total failed payments.
Use aggregate functions.
*/
;with cte as(
SELECT *,CASE WHEN payment_status = 'Success' THEN 1 ELSE 0 END AS Successful_payments		,	
	     CASE WHEN payment_status = 'Pending' THEN 1 ELSE 0 END AS Pending_payments         ,
		 CASE WHEN payment_status = 'Failed'  THEN 1 ELSE 0 END AS Failed_payments
			  FROM Payments1
)
SELECT COUNT(1) AS Total_payment_records,
	   SUM(Successful_payments)	AS Total_Successful_payments,
	   SUM(Pending_payments)    AS Total_Pending_payments,
	   SUM(Failed_payments)		AS Total_Failed_payments
	   FROM cte