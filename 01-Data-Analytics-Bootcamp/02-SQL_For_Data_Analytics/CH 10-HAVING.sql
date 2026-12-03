----------------------------------------------------------HAVING------------------------------------------------------------------------------
---1.	Write an SQL query to find departments having more than 2 employees from the Employees table
SELECT department,COUNT(1) AS Total_employees FROM Employees GROUP BY department HAVING COUNT(1)>2
---2.	Write an SQL query to find departments whose average salary is greater than ₹80,000
SELECT department,AVG(salary) AS Average_salary FROM Employees GROUP BY department HAVING AVG(salary) > 80000 ORDER BY 2 DESC
---3.	Write an SQL query to find cities having more than 2 employees
SELECT city,COUNT(1) AS Total_employees FROM Employees GROUP BY city HAVING COUNT(1) > 2 ORDER BY 2 DESC
---4.	Write an SQL query to find departments where the total salary of employees is greater than ₹2,00,000
SELECT department,SUM(salary) AS Total_salary FROM Employees GROUP BY department HAVING SUM(salary) > 200000 ORDER BY 2 DESC
---5.	Write an SQL query to find departments having a maximum salary greater than ₹1,40,000
SELECT department,MAX(salary) AS Maximum_salary FROM Employees GROUP BY department HAVING MAX(salary) > 140000 ORDER BY 2 DESC
---6.	Write an SQL query to find customers who have placed more than 3 orders
SELECT customer_id,COUNT(1) AS Total_orders FROM orders GROUP BY customer_id HAVING COUNT(1) > 3 ORDER BY 2 DESC
---7.	Write an SQL query to find customers whose total order amount is greater than ₹5,000
SELECT customer_id,SUM(order_amount) AS Total_order_amount FROM orders GROUP BY customer_id HAVING SUM(order_amount) > 5000 ORDER BY 2 DESC
---8.	Write an SQL query to find customers whose average order amount is greater than ₹2,000
SELECT customer_id,AVG(order_amount) AS Average_order_amount FROM orders GROUP BY customer_id HAVING AVG(order_amount) > 2000 ORDER BY 2 DESC
---9.	Write an SQL query to find payment modes having more than 2 successful payments from the Payments1 table
SELECT payment_mode,COUNT(1) AS Total_successful_payments FROM Payments1 WHERE payment_status = 'Success' GROUP BY payment_mode HAVING COUNT(1) > 2 ORDER BY 2 DESC
---10.	Write an SQL query to find product categories whose average product price is greater than ₹10,000
SELECT category,AVG(price) AS Average_product_price FROM products GROUP BY category HAVING AVG(price) > 10000 ORDER BY 2 DESC