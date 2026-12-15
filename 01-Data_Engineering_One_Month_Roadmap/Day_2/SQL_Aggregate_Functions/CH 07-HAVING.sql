-------------------------------------------------HAVING--------------------------------------------------------------------------------------------
---1.	Display departments having more than 2 employees
SELECT department,COUNT(1) AS Total_employees FROM Employees WHERE department IS NOT NULL GROUP BY department HAVING COUNT(1) > 2 ORDER BY 2 DESC
---2.	Display departments whose total salary exceeds ₹2,00,000
SELECT department,SUM(salary) AS Total_salary FROM Employees WHERE department IS NOT NULL GROUP BY department HAVING SUM(salary) > 200000 ORDER BY 2 DESC
---3.	Display departments whose average salary exceeds ₹80,000
SELECT department,AVG(salary) AS Average_salary FROM Employees WHERE department IS NOT NULL GROUP BY department HAVING AVG(salary) > 80000 ORDER BY 2 DESC
---4.	Display cities having more than 2 employees
SELECT city,COUNT(1) AS Total_employees FROM Employees WHERE city IS NOT NULL  GROUP BY city HAVING COUNT(1) > 2 ORDER BY 2 DESC
---5.	Display employee statuses having more than 3 employees
SELECT status,COUNT(1) AS Total_employees FROM Employees WHERE status IS NOT NULL GROUP BY status  HAVING COUNT(1) > 3 ORDER BY 2 DESC
---6.	Display departments having an average salary greater than ₹1,00,000
SELECT department,AVG(salary) AS Average_salary FROM Employees WHERE department IS NOT NULL GROUP BY department HAVING AVG(salary) > 100000 ORDER BY 2 DESC
---7.	Display departments whose minimum salary is greater than ₹50,000
SELECT department,MIN(salary) AS Minimum_salary FROM Employees WHERE department IS NOT NULL GROUP BY department HAVING MIN(salary) > 50000 ORDER BY 2 DESC
---8.	Display departments whose maximum salary exceeds ₹1,50,000
SELECT department,MAX(salary) AS Maximum_salary FROM Employees WHERE department IS NOT NULL GROUP BY department HAVING MAX(salary) > 150000 ORDER BY 2 DESC
---9.	Display customer_ids having more than 3 orders
SELECT customer_id,COUNT(1) AS Total_orders FROM orders WHERE customer_id IS NOT NULL GROUP BY customer_id HAVING COUNT(1) > 3 ORDER BY 2 DESC
---10.	Display customer_ids whose total order amount exceeds ₹5,000
SELECT customer_id,SUM(order_amount) AS Total_order_amount FROM orders WHERE customer_id IS NOT NULL GROUP BY customer_id HAVING SUM(order_amount) > 5000 ORDER BY 2 DESC
---11.	An HR department wants to identify departments with at least 3 employees and a total salary expenditure greater than ₹2,00,000.
SELECT department, COUNT(1) AS Total_employees,SUM(salary) AS Total_salary_expenditure FROM Employees WHERE department IS NOT NULL GROUP BY department  HAVING COUNT(1) >= 3 AND SUM(salary) > 200000 ORDER BY 2 DESC
---12.	Identify customers whose average order amount exceeds ₹1,000
SELECT customer_id, AVG(order_amount) AS Average_order_amount FROM orders WHERE customer_id IS NOT NULL GROUP BY customer_id HAVING AVG(order_amount) > 1000 ORDER BY 2 DESC
---13.	An e-commerce company wants to identify product categories having an average product price greater than ₹10,000
SELECT category,AVG(price) AS Average_price FROM products WHERE category IS NOT NULL GROUP BY category HAVING AVG(price) > 10000 ORDER BY 2 DESC
---14.	Identify payment statuses having at least 2 payment records
SELECT payment_status,COUNT(1) AS Total_payments FROM Payments1 WHERE payment_status IS NOT NULL GROUP BY payment_status HAVING COUNT(1) >= 2 ORDER BY 2 DESC
---15.	A business wants to identify customers whose total order amount is greater than ₹10,000
SELECT customer_id,SUM(order_amount) AS Total_order_amount FROM orders GROUP BY customer_id HAVING SUM(order_amount) > 10000 ORDER BY 2 DESC