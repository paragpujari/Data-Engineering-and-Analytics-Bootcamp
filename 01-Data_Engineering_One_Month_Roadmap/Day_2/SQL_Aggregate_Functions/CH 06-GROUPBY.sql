-------------------------------------------------------GROUPBY--------------------------------------------------------------------------------
---1.	Write a query to display the total number of employees in each department
SELECT department,COUNT(1) AS Total_employees FROM Employees WHERE department IS NOT NULL GROUP BY department ORDER BY 2 DESC
---2.	Write a query to calculate the total salary paid to employees in each department
SELECT department,SUM(salary) AS Total_salary FROM Employees WHERE department IS NOT NULL GROUP BY department ORDER BY 2 DESC
---3.	Write a query to calculate the average salary of employees in each department
SELECT department, AVG(salary) AS Average_salary FROM Employees WHERE department IS NOT NULL GROUP BY department ORDER BY 2 DESC
---4.	Write a query to find the minimum salary in each department
SELECT department, MIN(salary) AS Minimum_salary FROM Employees WHERE department IS NOT NULL GROUP BY department ORDER BY 2 DESC
---5.	Write a query to find the maximum salary in each department
SELECT department,MAX(salary) AS Maximum_salary FROM Employees WHERE department IS NOT NULL GROUP BY department ORDER BY 2 DESC
---6.	Write a query to count the number of employees in each city
SELECT city,COUNT(1) AS Total_employees FROM Employees WHERE city IS NOT NULL GROUP BY city ORDER BY 2 DESC
---7.	Write a query to calculate the total salary paid to employees in each city
SELECT city, SUM(salary) AS Total_salary FROM Employees WHERE city IS NOT NULL GROUP BY city ORDER BY 2 DESC
---8.	Write a query to calculate the average salary for each employee status (Active and Inactive)
SELECT status,AVG(salary) AS Average_salary FROM Employees WHERE status IS NOT NULL GROUP BY status ORDER BY 2 DESC
---9.	Write a query to count the number of employees hired in each year
SELECT YEAR(Hire_Date) AS Years,COUNT(1) AS Total_employees FROM Employees WHERE Hire_Date IS NOT NULL GROUP BY YEAR(Hire_Date) ORDER BY 2 DESC
---10.	Write a query to calculate the total order amount for each customer
SELECT customer_id,SUM(order_amount) AS Total_order_amount FROM orders WHERE customer_id IS NOT NULL GROUP BY customer_id ORDER BY 2 DESC
---11.	An HR department wants to analyse its workforce. Write a query to display the total number of employees and average salary for each department
SELECT department,COUNT(1) AS Total_employees, AVG(salary) AS Average_salary FROM Employees WHERE department IS NOT NULL GROUP BY department ORDER BY 2 DESC, 3 DESC
---12.	An e-commerce company wants to analyse customer purchasing behaviour. Calculate the total order amount and number of orders placed by each customer
SELECT customer_id,SUM(order_amount) AS Total_order_amount,COUNT(1) AS Total_orders FROM orders WHERE customer_id IS NOT NULL GROUP BY customer_id ORDER BY 2 DESC, 3 DESC
---13.	A business wants to analyse monthly sales performance. Calculate the total order amount for each month using the Orders table
SELECT YEAR(order_date) , MONTH(order_date), SUM(order_amount) AS Total_order_amount 
FROM orders 
WHERE order_date IS NOT NULL
GROUP BY YEAR(order_date) , MONTH(order_date)
ORDER BY 3 DESC
---14.	An e-commerce company wants to monitor payment performance. Count the number of payments for each payment status (Success, Pending and Failed)
SELECT payment_status,COUNT(1) AS Total_payments FROM Payments1 WHERE payment_status IS NOT NULL GROUP BY payment_status ORDER BY 2 DESC
---15.	A retail company wants to analyse its product catalogue. Calculate the total number of products and average product price for each product category
SELECT 
category,
COUNT(1) AS Total_products, 
AVG(price) AS Average_product_price
FROM products
WHERE category IS NOT NULL
GROUP BY category
ORDER BY 
2 DESC,
3 DESC