---------------------------------------------------------Aggregate Conditions-------------------------------------------------------------------------------
---1.	Find departments where the employee count is greater than 2
SELECT department,COUNT(1) AS Employee_count FROM Employees WHERE department IS NOT NULL GROUP BY department HAVING COUNT(1)>2 ORDER BY 2 DESC
---2.	Find departments where the average salary is greater than ₹75,000
SELECT department,AVG(salary) AS Average_salary FROM Employees WHERE department IS NOT NULL GROUP BY department HAVING AVG(salary) > 75000 ORDER BY 2 DESC
---3.	Find departments where the total salary is greater than ₹2,00,000
SELECT department,SUM(salary) AS Total_salary FROM Employees WHERE department IS NOT NULL GROUP BY department HAVING SUM(salary) > 200000 ORDER BY 2 DESC
---4.	Find cities where the employee count is at least 2
SELECT city,COUNT(1) AS Total_employees FROM Employees WHERE city IS NOT NULL GROUP BY city HAVING COUNT(1) >= 2 ORDER BY 2 DESC
---5.	Find employee statuses where the employee count is greater than 3
SELECT status,COUNT(1) AS Employee_count FROM Employees WHERE status IS NOT NULL GROUP BY status HAVING COUNT(1) > 3 ORDER BY 2 DESC
---6.	Find departments where the maximum salary is greater than ₹1,00,000 but the average salary is less than ₹1,00,000
SELECT department,MAX(salary) AS Maximum_salary,AVG(salary) AS Average_salary FROM Employees WHERE department IS NOT NULL 
GROUP BY department  
HAVING MAX(salary) > 100000 AND AVG(salary) < 100000 
ORDER BY 2 DESC
---7.	Find departments where the minimum salary is greater than ₹50,000 and the maximum salary is greater than ₹1,00,000
SELECT department,MIN(salary) AS Minimum_salary, MAX(salary) AS Maximum_salary
FROM Employees 
WHERE department IS NOT NULL
GROUP BY department
HAVING MIN(salary) > 50000 AND MAX(salary) > 100000
ORDER BY 2 DESC, 3 DESC
---8.	Find departments where the total salary is between ₹1,00,000 and ₹5,00,000
SELECT department,SUM(salary) AS Total_salary
FROM Employees 
WHERE department IS NOT NULL
GROUP BY department
HAVING SUM(salary) BETWEEN 100000 AND 500000
ORDER BY 2 DESC
---9.	Find customers who have placed at least 2 orders and whose average order amount exceeds ₹1,000
SELECT customer_id,COUNT(1) AS Total_orders,AVG(order_amount) AS Average_order_amount
FROM orders 
WHERE customer_id IS NOT NULL
GROUP BY customer_id
HAVING COUNT(1) >= 2 AND AVG(order_amount) > 1000
ORDER BY 2 DESC
---10.	Find customers whose total order amount is greater than ₹5,000 and whose maximum order amount exceeds ₹2,000
SELECT customer_id,SUM(order_amount) AS Total_order_amount, MAX(order_amount) AS Maximum_order_amount
FROM orders 
WHERE customer_id IS NOT NULL
GROUP BY customer_id
HAVING SUM(order_amount) > 5000 AND MAX(order_amount) > 2000
ORDER BY 2 DESC, 3 DESC
---11.	An HR manager wants departments with more than 2 employees, an average salary above ₹80,000, and a maximum salary above ₹1,00,000. Identify those departments
SELECT department,COUNT(1) AS Total_employees,AVG(salary) AS Average_salary,MAX(salary) AS Maximum_salary
FROM Employees 
WHERE department IS NOT NULL
GROUP BY department
HAVING COUNT(1) > 2 AND AVG(salary) > 80000 AND MAX(salary) > 100000
ORDER BY 2 DESC
---12.	A business wants to identify customers who have placed at least 3 orders and whose total order value exceeds ₹5,000
SELECT customer_id,COUNT(1) AS Total_orders, SUM(order_amount) AS Total_order_amount
FROM orders
GROUP BY customer_id
HAVING COUNT(1) >= 3 AND SUM(order_amount) > 5000
ORDER BY 2 DESC,3 DESC
---13.	Identify product categories where the average product price exceeds ₹5,000 and the maximum product price exceeds ₹10,000
SELECT category,AVG(price) AS Average_product_price ,MAX(price) AS Maximum_product_price
FROM products 
WHERE category IS NOT NULL
GROUP BY category
HAVING AVG(price) > 5000 AND MAX(price) > 10000
ORDER BY 2 DESC, 3 DESC
---14.	A finance team wants to identify payment statuses with at least 2 records and a payment count greater than the number of failed payments
;with cte1 as(
SELECT payment_status,COUNT(1) AS Total_payment_records 
FROM Payments1 
WHERE payment_status IS NOT NULL
GROUP BY payment_status
HAVING COUNT(1) >= 2
),cte2 as(
SELECT payment_status,COUNT(1) AS Total_failed_payments
FROM Payments1 
WHERE payment_status = 'Failed'
GROUP BY payment_status
)
SELECT 
a.payment_status,
a.Total_payment_records,
b.Total_failed_payments
FROM cte1 a
CROSS JOIN    cte2 b
WHERE         a.Total_payment_records > b.Total_failed_payments
ORDER BY 2 DESC
---15.	An e-commerce company wants to identify customers whose total order amount is positive, average order amount is greater than ₹500, and minimum order amount is negative
SELECT customer_id, 
SUM(order_amount) AS Total_order_amount,
AVG(order_amount) AS Average_order_amount, 
MIN(order_amount) AS Minimum_order_amount
FROM orders 
WHERE customer_id IS NOT NULL
GROUP BY customer_id
HAVING SUM(order_amount) > 0 AND AVG(order_amount) >500 AND MIN(order_amount) < 0
ORDER BY 2 DESC,3 DESC, 4 DESC