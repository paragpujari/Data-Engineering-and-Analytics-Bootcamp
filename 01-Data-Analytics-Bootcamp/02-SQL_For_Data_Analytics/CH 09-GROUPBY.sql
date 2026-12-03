-----------------------------------------------------GROUP BY--------------------------------------------------------------------------------
---Q1. Write an SQL query to display the total number of employees in each department.
SELECT department,COUNT(1) AS Total_employees FROM Employees GROUP BY department
---Q2. Write an SQL query to calculate the average salary of employees in each department.
SELECT department,AVG(salary) AS Average_salary FROM Employees GROUP BY department ORDER BY 2 DESC
---Q3. Write an SQL query to find the total salary paid in each department.
SELECT department,SUM(salary) AS Total_salary FROM Employees GROUP BY department ORDER BY 2 DESC
---Q4. Write an SQL query to count the number of customers in each city.
SELECT city,COUNT(1) AS Total_customers FROM customers GROUP BY city
---Q5. Write an SQL query to calculate the total sales amount for each customer.
SELECT customer_id,SUM(order_amount) AS Total_sales_amount FROM orders GROUP BY customer_id ORDER BY 2 DESC
---Q6. Write an SQL query to find the maximum salary in each department.
SELECT department,MAX(salary) AS Maximum_salary FROM Employees GROUP BY department ORDER BY 2 DESC
---Q7. Write an SQL query to find the minimum salary in each department.
SELECT department,MIN(salary) AS Minimum_salary FROM Employees GROUP BY department ORDER BY 2 DESC
---Q8. Write an SQL query to calculate the total order amount for each customer for each month.
SELECT YEAR(order_date) AS Years, MONTH(order_date) as months, customer_id,SUM(order_amount) AS Total_order_amount
FROM orders
GROUP BY YEAR(order_date),MONTH(order_date),customer_id
ORDER BY 2 DESC
---Q9. Write an SQL query to count the number of products in each category.
SELECT category,COUNT(1) AS Total_products FROM products GROUP BY category ORDER BY 2 DESC
---Q10. Write an SQL query to calculate the average product price in each category.
SELECT category,AVG(price) AS Average_product_price FROM products GROUP BY category ORDER BY 2 DESC
---Q11. The HR team wants a department-wise salary report. Display department ID, total employees, average salary, and total salary for each department.
SELECT dept_id,COUNT(1) AS Total_employees,AVG(salary) AS Average_salary, SUM(salary) AS Total_salary FROM Employees GROUP BY dept_id
---Q12. An e-commerce company wants to analyze customer purchasing behavior. Find the total number of orders and total purchase amount for each customer.
SELECT customer_id,COUNT(1) AS Total_orders,SUM(order_amount) AS Total_purchase_amount FROM orders GROUP BY customer_id
---Q13. The finance team wants to analyze payment transactions. Find the number of payments for each payment mode.
SELECT payment_mode,COUNT(1) AS Total_payments FROM Payments1 GROUP BY payment_mode ORDER BY 2 DESC
---Q14. The sales team wants a monthly revenue report. Calculate the total order amount for each month.
SELECT YEAR(order_date) AS Years, MONTH(order_date) as months, SUM(order_amount) AS Total_order_amount FROM orders GROUP BY YEAR(order_date), MONTH(order_date)
---Q15. The business team wants to identify product categories generating the highest revenue. Calculate the total product price for each category.
SELECT category,SUM(price) AS Total_product_price FROM products GROUP BY category ORDER BY 2 DESC