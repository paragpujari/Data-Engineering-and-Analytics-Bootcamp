-----------------------------------------------Subqueries----------------------------------------------------------------------------------------
---1.	Write a subquery to retrieve employees whose salary is greater than the average salary of all employees.
SELECT * FROM Employees WHERE salary > (
SELECT AVG(salary) AS Average_salary FROM Employees
)ORDER BY salary
---2.	Write a subquery to retrieve employees who belong to the IT department using the Departments table
SELECT * FROM Employees WHERE dept_id IN (
SELECT dept_id FROM Departments WHERE dept_name = 'IT'
)ORDER BY salary
---3.	Write a subquery to retrieve products whose price is greater than the average price of all products
SELECT * FROM products WHERE price > (
SELECT AVG(price) AS Average_price FROM products
)ORDER BY price
---4.	Write a subquery to retrieve customers who have placed at least one order
SELECT * FROM customers WHERE customer_id IN (
SELECT customer_id FROM orders 
)ORDER BY 1
---5.	Write a subquery to retrieve employees who earn the highest salary in the Employees table
SELECT emp_name AS Name FROM Employees WHERE salary IN (
SELECT MAX(salary) AS Highest_salary FROM Employees
)ORDER BY 1
---6.	Write a subquery to retrieve employees whose salary is greater than the average salary of their respective departments
;with cte1 as(
SELECT * FROM Employees
),cte2 as(
SELECT department,AVG(salary) AS Average_salary
FROM Employees
GROUP BY department
)
SELECT * FROM cte1 a
JOIN          cte2 b
ON            a.department = b.department
WHERE         a.salary > b.Average_salary
---7.	Write a subquery to retrieve customers who have placed orders with an order amount greater than ₹2,000
SELECT * FROM customers WHERE customer_id IN (
SELECT customer_id FROM orders WHERE order_amount > 2000
)ORDER BY 1
---8.	Write a subquery to retrieve departments whose employee count is greater than the average employee count across all departments
;with cte1 as(
SELECT department,COUNT(emp_id) AS Employee_count
FROM Employees
GROUP BY department
),cte11 as(
SELECT AVG(CONVERT(DECIMAL(10,2),Employee_count)) AS Average_Employee_count
FROM cte1 
)
SELECT a.department
FROM cte1 a
CROSS JOIN cte11 b
WHERE a.Employee_count > b.Average_Employee_count
---9.   The HR team wants to identify employees who earn more than the highest salary of employees working in the HR department. Write a query using a subquery
SELECT emp_name FROM Employees WHERE salary >(
SELECT MAX(salary) AS Highest_salary FROM Employees WHERE department = 'HR'
)ORDER BY 1
---10.	The finance team wants to identify customers whose total order amount is greater than the average total order amount per customer. Write a query using subqueries
;with cte1 as(
SELECT customer_id,SUM(order_amount) AS Total_order_amount
FROM orders
GROUP BY customer_id
),cte11 as(
SELECT AVG(CONVERT(DECIMAL(10,2),Total_order_amount)) AS Average_Total_order_amount
FROM cte1
)
SELECT * FROM 
cte1 a
CROSS JOIN cte11 b
WHERE a.Total_order_amount > b.Average_Total_order_amount
ORDER BY 2 DESC