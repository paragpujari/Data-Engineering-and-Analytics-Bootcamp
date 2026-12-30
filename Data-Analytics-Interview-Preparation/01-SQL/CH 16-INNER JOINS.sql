----------------------------------------------------INNER JOINS-------------------------------------------------------------------------------------
---1. Write a SQL query to display employee ID, employee name, salary, and department name (Get the common records)
SELECT 
e.emp_id						AS			[Employee ID]						,
e.emp_name						AS			[Employee Name]						,
e.salary						AS			[salary]							,
d.dept_name						AS			[Department Name]
FROM Employees e
INNER JOIN Departments d
ON   e.dept_id = d.dept_id
ORDER BY 1
---2. Write a SQL query to display the employee ID, employee name, department name, and salary of employees who belong to the IT department (Get the common records)
SELECT 
e.emp_id						AS			[Employee ID]						,
e.emp_name						AS			[Employee Name]						,
d.dept_name						AS			[Department Name]					,
ISNULL(e.salary,0)				AS			[Salary]
FROM Employees e
INNER JOIN Departments d
ON   e.dept_id = d.dept_id
WHERE d.dept_name = 'IT'
ORDER BY 4 DESC
---3. Write a SQL query to display customer ID, customer name, order ID, order date, and order amount for customers who have placed orders. (Get the common records)
SELECT 
c.customer_id					AS			[Customer ID]						,
c.customer_name					AS			[Customer Name]						,
o.order_id						AS			[order ID]							,
o.order_date					AS			[order date]						,
o.order_amount					AS			[order amount]
FROM customers c
INNER JOIN Orders o
ON   c.customer_id = o.customer_id
ORDER BY 1
---4. Write a SQL query to display only customer names and cities of customers who have placed at least one order
;with cte as(
SELECT c.customer_name, COUNT(o.order_id) AS Total_orders
FROM customers c
INNER JOIN orders o
ON   c.customer_id = o.customer_id
GROUP BY c.customer_name
HAVING COUNT(o.order_id) >= 1
),cte1 as(
SELECT * FROM customers
)
SELECT 
a.customer_name												,
a.city														
FROM cte1 a
INNER JOIN    cte  b
ON            a.customer_name = b.customer_name
---5. Write a SQL query to display order ID, customer ID, order amount, payment mode, and payment status for orders that have successful payments. Get the common records
SELECT 
o.order_id									AS			[order ID]								,
o.customer_id								AS			[customer ID]							,
o.order_amount								AS			[order amount]							,
p.payment_mode								AS			[Payment Mode]							,
p.payment_status							AS			[Payment Status]
FROM       orders o
INNER JOIN Payments1 p
ON   o.order_id = p.order_id
WHERE p.payment_status = 'Success'
ORDER BY 1
---6. Write a SQL query to display order ID, customer ID, order amount, and payment mode for orders paid through UPI
SELECT 
o.order_id									AS			[Order ID]								,
o.customer_id								AS			[Customer ID]							,
o.order_amount								AS			[Order Amount]							,
p.payment_mode								AS			[Payment Mode]
FROM orders o
INNER JOIN Payments1 p
ON   o.order_id = p.order_id
WHERE   p.payment_mode = 'UPI'
ORDER BY 1
---7. Write a SQL query to display employee ID, employee name, department ID, and department name. Exclude employees who do not have a matching department record. Get the common records
SELECT 
e.emp_id									AS			[Employee ID]							,
e.emp_name									AS			[Employee Name]							,
d.dept_id									AS			[department ID]							,
d.dept_name									AS			[department name]
FROM Employees e
INNER JOIN Departments d
ON   e.dept_id = d.dept_id
WHERE e.department = d.dept_name
ORDER BY 1
---8. Write a SQL query to display customer name, order ID, order date, and order amount for customers whose order amount is greater than 2,000
SELECT 
c.customer_name								AS			[customer name]							,
o.order_id									AS			[order ID]								,
o.order_date								AS			[order date]							,
o.order_amount								AS			[order amount]
FROM customers c
INNER JOIN orders o
ON   c.customer_id = o.customer_id
WHERE o.order_amount > 2000
ORDER BY 4 DESC
---9. Write a SQL query to display customer ID, customer name, and total number of orders placed by each customer. Include only customers who have placed at least one order
SELECT c.customer_id, c.customer_name, COUNT(o.order_id) AS Total_orders
FROM customers c
INNER JOIN orders o
ON   c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) >= 1
ORDER BY 3 DESC
---10. Write a SQL query to display customer name, order ID, order amount, payment mode, and payment status. Display only customers whose orders have successful payments
SELECT 
c.customer_name								AS			[Customer name]							,
o.order_id									AS			[order    ID]							,
o.order_amount								AS			[order    amount]						,
p.payment_mode								AS			[payment mode]							,
p.payment_status							AS			[payment status]
FROM customers c 
JOIN orders o ON c.customer_id = o.customer_id
JOIN Payments1 p ON o.order_id = p.order_id
WHERE p.payment_status = 'Success'
ORDER BY 1