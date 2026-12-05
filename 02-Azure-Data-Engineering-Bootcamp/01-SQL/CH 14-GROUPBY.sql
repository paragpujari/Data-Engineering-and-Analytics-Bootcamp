----------------------------------------------------GROUP BY------------------------------------------------------------------------------------
---1.	Write an SQL query to find the total number of employees in each department using the Employees table
SELECT department,COUNT(1) AS Total_employees FROM Employees GROUP BY department
---2.	Write an SQL query to calculate the total salary paid to employees in each department
SELECT department,SUM(salary) AS Total_salary FROM Employees GROUP BY department
---3.	Write an SQL query to find the total number of employees in each city
SELECT city,COUNT(1) AS Total_employees FROM Employees GROUP BY city
---4.   
/*
Write an SQL query to calculate the following for each department:
- Total salary
- Average salary
- Maximum salary
- Minimum salary
*/
SELECT department, SUM(salary) AS Total_Salary, AVG(salary) AS Average_salary, MAX(salary) AS Maximum_salary, MIN(salary) AS Minimum_Salary
FROM Employees
GROUP BY department
---5.	Write an SQL query to find the total number of customers in each city using the Customers table
SELECT city,COUNT(1) AS Total_customers FROM customers GROUP BY city
---6.	
/*
Write an SQL query to calculate the following for each customer in the Orders table:
- Total number of orders
- Total order amount
- Average order amount
*/
SELECT customer_id,COUNT(1) AS Total_numbers_orders, SUM(order_amount) AS Total_order_amount, AVG(order_amount) AS Average_order_amount 
FROM orders
GROUP BY customer_id
---7.	
/*
Write an SQL query to calculate the following for each product category:
- Total number of products
- Average product price
- Highest product price
- Lowest product price
*/
SELECT category,COUNT(1) AS Total_products, AVG(price) AS Average_product_price, MAX(price) AS Highest_product_price, MIN(price) AS Lowest_product_price
FROM products
GROUP BY category
ORDER BY  3 DESC, 4 DESC, 5 DESC
---8.	
/*
The finance team wants to understand payment performance.

Write an SQL query using the Payments1 table to find:
- Total number of payments for each payment status.
- Total number of payments for each payment mode.
*/
SELECT payment_status,COUNT(1) AS Total_payments FROM Payments1 GROUP BY payment_status ORDER BY 2 DESC
SELECT payment_mode,COUNT(1) AS Total_payments FROM Payments1 GROUP BY payment_mode ORDER BY 2 DESC

---9. The business team wants to analyse monthly sales performance. Write an SQL query using the Orders table to calculate the total sales amount for each month.
SELECT YEAR(order_date),MONTH(order_date), SUM(order_amount) AS Total_order_amount
FROM orders
GROUP BY YEAR(order_date),MONTH(order_date)
ORDER BY 3 DESC
---10.	
/*
The HR team wants a salary summary for each department.

Write an SQL query to calculate:
- Total employees in each department.
- Total salary paid.
- Average employee salary.
Use the Employees table and exclude employees whose salary is NULL.
*/
SELECT 
department									,
COUNT(1)		AS	Total_employees			,
SUM(salary)		AS	Total_salary			,
AVG(salary)		AS	Average_salary
FROM Employees WHERE salary IS NOT NULL
GROUP BY department
ORDER BY 2 DESC