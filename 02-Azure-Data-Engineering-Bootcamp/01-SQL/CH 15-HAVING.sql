------------------------------------------------HAVING----------------------------------------------------------------------------------------
---1.	Write an SQL query to display departments having more than 2 employees using the Employees table
SELECT department,COUNT(1) AS Total_employees FROM Employees GROUP BY department HAVING COUNT(1)>2 ORDER BY 2 DESC
---2.	Write an SQL query to display departments where the total salary is greater than ₹200,000
SELECT department,SUM(salary) AS Total_salary FROM Employees GROUP BY department HAVING SUM(salary) > 200000 ORDER BY 2 DESC
---3.	Write an SQL query to display cities having more than 1 customer using the Customers table
SELECT city,COUNT(1) AS Total_customers FROM customers GROUP BY city HAVING COUNT(1) > 1 ORDER BY 2 DESC
---4.	Write an SQL query to display departments where the average employee salary is greater than ₹100,000
SELECT department,AVG(salary) AS Average_salary FROM Employees GROUP BY department HAVING AVG(salary) > 100000 ORDER BY 2 DESC
---5.	Write an SQL query to display customers who have placed more than 2 orders using the Orders table
SELECT customer_id,COUNT(1) AS Total_orders FROM orders GROUP BY customer_id HAVING COUNT(1) > 2 ORDER BY 2 DESC
---6.	Write an SQL query to display product categories where the average product price is greater than ₹5,000
SELECT category,AVG(price) AS Average_product_price FROM products GROUP BY category HAVING AVG(price)>5000 ORDER BY 2 DESC
---7.	Write an SQL query to display departments where the difference between the highest and lowest employee salaries is greater than ₹50,000
SELECT 
department								,
MAX(salary) as Highest_salary			,
MIN(salary) AS Lowest_Salary			,
MAX(salary) - MIN(salary) AS Salary_Diff
FROM Employees WHERE salary IS NOT NULL 
GROUP BY department
HAVING MAX(salary) - MIN(salary) > 50000
ORDER BY 4 DESC
---8.	The business team wants to identify high-value customers. Write an SQL query to display customers whose total order amount is greater than ₹5,000 using the Orders table.
SELECT customer_id						,
SUM(order_amount) AS Total_order_amount
FROM orders
GROUP BY customer_id
HAVING SUM(order_amount)>5000
ORDER BY 2 DESC
---9.	The sales team wants to identify months with strong sales performance. Write an SQL query to display months where the total order amount is greater than ₹10,000 using the Orders table.
SELECT YEAR(order_date), MONTH(order_date), SUM(order_amount) AS Total_order_amount
FROM orders
GROUP BY YEAR(order_date), MONTH(order_date)
HAVING SUM(order_amount) > 10000
ORDER BY 3 DESC
---10.	
/*
The finance team wants to identify payment modes with multiple successful transactions.

Write an SQL query using the Payments1 table to display payment modes having more than 2 successful payments.
*/
SELECT payment_mode,COUNT(1) AS Total_successful_payments
FROM Payments1 
WHERE payment_status = 'Success'
GROUP BY payment_mode
HAVING COUNT(1)>2
ORDER BY 2 DESC