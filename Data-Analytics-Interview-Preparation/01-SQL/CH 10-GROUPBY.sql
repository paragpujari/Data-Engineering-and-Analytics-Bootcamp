---------------------------------------------------------GROUP BY--------------------------------------------------------------------------------
---1.	Write a SQL query to display the total number of employees in each department
SELECT department, COUNT(1) AS Total_employees FROM Employees WHERE department IS NOT NULL GROUP BY department ORDER BY 2 DESC
---2.	Write a SQL query to calculate the total salary paid to employees in each department
SELECT department, SUM(salary) AS Total_salary FROM Employees WHERE department IS NOT NULL GROUP BY department ORDER BY 2 DESC
---3.	Write a SQL query to find the average salary of employees in each department
SELECT department,AVG(salary) AS Average_salary FROM Employees WHERE department IS NOT NULL GROUP BY department ORDER BY 2 DESC
---4.	Write a SQL query to display the number of employees in each department and city combination
SELECT department,city,COUNT(1) AS Total_employees FROM Employees GROUP BY department,city ORDER BY 3 DESC
---5.	Write a SQL query to calculate the total order amount for each customer
SELECT c.customer_name, SUM(o.order_amount) AS Total_order_Amount
FROM customers c
INNER JOIN orders o
ON   c.customer_id = o.customer_id
GROUP BY c.customer_name
ORDER BY 2 DESC
---6.	Write a SQL query to find the minimum and maximum product price in each product category
SELECT category, MAX(price) AS Maximum_price, MIN(price) AS Minimum_price
FROM products WHERE category IS NOT NULL
GROUP BY category
ORDER BY 2 DESC, 3 DESC
---7.	Write a SQL query to calculate the total number of orders and total order amount for each customer and month
SELECT customer_id, YEAR(order_date), MONTH(order_date), COUNT(1) AS Total_orders, SUM(order_amount) AS Total_order_amount
FROM orders 
WHERE customer_id IS NOT NULL
GROUP BY customer_id,YEAR(order_date), MONTH(order_date)
ORDER BY 3 DESC, 4 DESC
---8.	Write a SQL query to calculate the total number of employees and average salary for each department and employment status combination
SELECT department,status,COUNT(1) AS Total_employees,AVG(salary) AS Average_salary
FROM Employees 
WHERE department IS NOT NULL AND status IS NOT NULL
GROUP BY department,status
ORDER BY  3 DESC, 4 DESC
---9.	An e-commerce company wants to analyse its sales performance. Write a SQL query to display the total number of orders and total revenue for each customer city
SELECT c.city, COUNT(1) AS Total_orders, SUM(o.order_amount) AS Total_revenue
FROM customers c
INNER JOIN orders o
ON   c.customer_id = o.customer_id
WHERE c.city IS NOT NULL
GROUP BY c.city
ORDER BY 2 DESC
---10.	A company wants to analyse payment performance. Write a SQL query to display the total number of payments for each payment mode and payment status combination
SELECT payment_mode, payment_status,COUNT(1) AS Total_payments
FROM Payments1 
WHERE payment_mode IS NOT NULL AND payment_status IS NOT NULL
GROUP BY payment_mode, payment_status
ORDER BY 3 DESC