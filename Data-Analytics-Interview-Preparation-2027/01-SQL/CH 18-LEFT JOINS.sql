----------------------------------------------------------LEFT JOINS-------------------------------------------------------------------------------
---1.	Write a SQL query to display employee ID, employee name, salary, and department name. Include all employees, even if they do not belong to any department.
SELECT 
e.emp_id					AS		[Employee ID]							,
e.emp_name					AS		[Employee Name]							,
e.salary					AS		[Salary]								,
d.dept_name					AS		[Department Name]
FROM Employees e
LEFT JOIN Departments d
ON   e.dept_id = d.dept_id
ORDER BY 1
---2. Write a SQL query to display all department IDs and department names, including all the departments that do not have any employees
SELECT 
d.dept_id					AS		[Department ID]							,
d.dept_name					AS		[Department Name]
FROM Departments d
LEFT JOIN Employees e
ON   d.dept_id = e.dept_id
ORDER BY 1
---3. Write a SQL query to display customer ID, customer name, order ID, order date, and order amount. Include all customers, even if they have not placed any orders.
SELECT 
c.customer_id				AS		[Customer ID]							,
c.customer_name				AS		[Customer Name]							,
o.order_id					AS		[Order	  ID]							,
o.order_date				AS		[order    Date]							,
o.order_amount				AS		[order   amount]
FROM customers c
LEFT JOIN orders o
ON   c.customer_id = o.customer_id
ORDER BY 1
---4. Write a SQL query to identify customers who have never placed any orders. Display customer ID, customer name, and city
SELECT 
c.customer_id				AS		[Customer ID]							,
c.customer_name				AS		[Customer Name]							,
c.city						AS		[City]									,
o.order_id					AS		[Order ID]
FROM customers c
LEFT JOIN orders o
ON   c.customer_id = o.customer_id
WHERE o.customer_id IS NULL
ORDER BY 1
---5. Write a SQL query to display employee ID, employee name, department ID, and department name. Include employees whose department ID is NULL or does not exist in the Departments table
SELECT 
e.emp_id					AS		[Employee ID]							,
e.emp_name					AS		[Employee Name]							,
d.dept_id					AS		[Department ID]							,
d.dept_name					AS		[Department Name]
FROM Employees e
LEFT JOIN Departments d
ON   e.dept_id = d.dept_id
WHERE d.dept_id IS NULL
ORDER BY 1
---6. Write a SQL query to display order ID, customer ID, order amount, payment mode, and payment status. Include all orders, even if they do not have any payment records
SELECT 
o.order_id					AS		[Order ID]						,
o.customer_id				AS		[Customer ID]					,
o.order_amount				AS		[Order Amount]					,
p.payment_mode				AS		[Payment Mode]					,
p.payment_status			AS		[Payment Status]
FROM 
orders o
LEFT JOIN Payments1 p
ON     o.order_id = p.order_id
ORDER BY 1
---7. 
/*
	Write a SQL query to display order ID, customer ID, order amount, payment mode, and payment status.

Include all orders that either:
- Have no payment record.
- Have a payment status other than Success.
*/
SELECT 
o.order_id				AS			[Order ID]								,
o.customer_id			AS			[Customer ID]							,
o.order_amount			AS			[Order Amount]							,
p.payment_mode			AS			[Payment Mode]							,
p.payment_status		AS			[Payment Status]
FROM orders o
LEFT JOIN Payments1 p
ON   o.order_id = p.order_id
WHERE p.payment_status IS NULL OR p.payment_status NOT IN ('Success')
ORDER BY 1
---8. Write a SQL query to display customer ID, customer name, and total number of orders placed by each customer. Include all the customers also who have never placed an order. Display 0 for customers without orders
SELECT 
c.customer_id					AS			[Customer  ID]							,
c.customer_name					AS			[Customer  Name]						,
ISNULL(COUNT(o.order_id),0)		AS			[Total orders]			
FROM customers c
LEFT JOIN orders o
ON   c.customer_id = o.customer_id
GROUP BY
c.customer_id																,
c.customer_name
ORDER BY 3 DESC
---9. Write a SQL query to display employee ID, employee name, department name, and salary. Include all employees, but display only employees whose department name is IT or HR. Employees without a matching department should also be included
SELECT 
e.emp_id								AS				[Employee ID]					,
e.emp_name								AS				[Employee Name]					,
e.salary								AS				[Employee Salary]				,
e.department							AS				[Employee Department]			,
d.dept_name								AS				[Department Name]
FROM Employees e
LEFT JOIN Departments d
ON   e.dept_id = d.dept_id
AND  d.dept_name IN ('IT','HR')
ORDER BY 1

---10.	Write a SQL query to display customer ID, customer name, order ID, order amount, payment mode, and payment status. Include all customers, even if they have not placed orders or do not have successful payment records.
SELECT 
c.customer_id							AS				[Customer ID]					,
c.customer_name							AS				[Customer Name]					,
o.order_id								AS				[Order ID]						,
o.order_amount							AS				[Order Amount]					,
p.payment_mode							AS				[Payment Mode]					,
p.payment_status						AS				[Payment Status]
FROM customers c
LEFT JOIN orders o ON c.customer_id	= o.customer_id
LEFT JOIN Payments1 p ON o.order_id	= p.order_id
ORDER BY 1