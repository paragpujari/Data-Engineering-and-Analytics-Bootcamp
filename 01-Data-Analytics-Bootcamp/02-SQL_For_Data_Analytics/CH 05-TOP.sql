------------------------------------------------------------TOP----------------------------------------------------------------------------------------------
---1.	Write a query to retrieve the top 5 employees with the highest salaries from the Employees table
SELECT TOP 5 * FROM Employees ORDER BY salary DESC
---2.	Write a query to display the top 3 most expensive products from the Products table
SELECT TOP 3 * FROM products ORDER BY price DESC
---3.	Write a query to retrieve the top 5 employees who joined most recently based on Hire_Date
SELECT TOP 5 * FROM Employees ORDER BY Hire_Date DESC
---4.	Write a query to retrieve the top 3 highest-paid employees belonging to the IT department
SELECT TOP 3 * FROM Employees WHERE department = 'IT' ORDER BY salary DESC
---5.	Write a query to display the top 5 orders with the highest order_amount from the Orders table
SELECT TOP 5 * FROM orders ORDER BY order_amount DESC
---6.	Write a query to retrieve the top 3 customers who have placed the highest number of orders
SELECT TOP 3 customer_id,COUNT(1) AS Total_orders FROM orders GROUP BY customer_id ORDER BY 2 DESC
---7.	Write a query to retrieve the top 2 highest-paid employees from each department
;with cte as(
SELECT ROW_NUMBER()OVER(PARTITION BY department ORDER BY salary DESC) AS rwn,* FROM Employees
)
SELECT * FROM cte WHERE rwn IN (1,2) ORDER BY salary DESC
---8.	Write a query to retrieve the top 5 most recent orders that have successful UPI payments. Display order_id, customer_id, order_date, order_amount, payment_mode, and payment_status
SELECT TOP 5 o.order_id,o.customer_id,o.order_date,o.order_amount,p.payment_mode,p.payment_status
FROM orders o
JOIN Payments1 p
ON   o.order_id = p.order_id
WHERE p.payment_mode = 'UPI' AND p.payment_status = 'Success'
ORDER BY o.order_date DESC
---9.	Write a query to identify the top 3 customers who have spent the highest total amount across all their orders. Display customer_id, customer_name, and total spending
SELECT TOP 3 c.customer_id,c.customer_name,SUM(o.order_amount) AS Total_spending
FROM customers c
JOIN orders o
ON   c.customer_id = o.customer_id
GROUP BY c.customer_id,c.customer_name
ORDER BY 3 DESC
---10.	Write a query to retrieve the top 5 highest-paid employees whose employment status is Active. Exclude employees with NULL salaries
SELECT TOP 5 * FROM Employees WHERE salary IS NOT NULL AND status = 'Active' ORDER BY salary DESC