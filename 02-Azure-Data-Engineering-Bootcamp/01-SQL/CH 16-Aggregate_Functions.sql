-----------------------------------------------------Aggregate Functions----------------------------------------------------------------------------------
---1.	Write an SQL query to count the total number of employees in the Employees table
SELECT COUNT(1) AS Total_employees FROM Employees
---2.	Write an SQL query to calculate the total salary paid to all employees in the Employees table
SELECT SUM(salary) AS Total_salary FROM Employees
---3.	
/*
Write an SQL query to calculate the following for the Employees table:
- Average employee salary
- Highest employee salary
- Lowest employee salary
*/

SELECT AVG(salary) AS Average_employee_salary, MAX(salary) AS Highest_employee_salary, MIN(salary) AS Lowest_employee_salary
FROM Employees
---4.	Write an SQL query to count the total number of employees whose email is not NULL and compare it with the total number of employee records
;with cte1 as(
SELECT COUNT(1) AS Total_employees FROM Employees WHERE email IS NOT NULL
),cte2 as(
SELECT COUNT(1) AS Total_overall_employees FROM Employees
)
SELECT *
FROM cte1 a
CROSS JOIN cte2 b
---5.	Write an SQL query to calculate the total order amount from the Orders table
SELECT SUM(order_amount) AS Total_order_amount FROM orders
---6.	Write an SQL query to calculate the average product price from the Products table
SELECT AVG(price) AS Average_product_price FROM products
---7.	
/*
Write an SQL query to calculate the following aggregate values from the Orders table:
- Total number of orders
- Total order amount
- Average order amount
- Maximum order amount
- Minimum order amount
*/

SELECT 
COUNT(1)		    AS Total_number_of_orders		,
SUM(order_amount)	AS Total_order_amount           ,
AVG(order_amount)   AS Average_order_amount         ,
MAX(order_amount)	AS Maximum_order_amount         ,
MIN(order_amount)	AS Minimum_order_amount
FROM orders

---8.	The company wants to know its total successful payment amount. Write an SQL query to calculate the total order amount associated with successful payments using the Orders and Payments1 tables
SELECT SUM(o.order_amount) AS Total_order_amount
FROM orders o
JOIN Payments1 p
ON   o.order_id = p.order_id
WHERE p.payment_status = 'Success'

---9.	The HR department wants to analyse employee salary information.Write an SQL query to calculate the average salary of all employees, considering only employees whose salary is available (not NULL)
SELECT AVG(salary) AS Average_salary FROM Employees WHERE salary IS NOT NULL

---10.	The business team wants an overall sales performance report.
/*
Write an SQL query to calculate:
- Total number of orders
- Total sales amount
- Average order value
- Highest order value
- Lowest order value
Use the Orders table and consider only positive order amounts.
*/
SELECT 
COUNT(1)			AS		Total_number_of_orders					,
SUM(order_amount)	AS		Total_sales_amount						,
AVG(order_amount)	AS		Average_order_value						,
MAX(order_amount)	AS		Highest_order_value						,
MIN(order_amount)	AS		Lowest_order_value
FROM Orders WHERE order_amount > 0