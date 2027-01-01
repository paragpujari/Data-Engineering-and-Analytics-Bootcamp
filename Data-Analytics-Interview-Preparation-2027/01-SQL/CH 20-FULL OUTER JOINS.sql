--------------------------------------------FULL OUTER JOINS----------------------------------------------------------------------------------
---1. Write a SQL query to display all employees and all departments, including employees who do not belong to any department and departments that do not have any employees
SELECT 
e.emp_id							AS			[Employee ID]					,
e.emp_name							AS			[Employee Name]					,
e.salary							AS			[Employee Salary]				,
e.city								AS			[Employee City]					,
e.email								AS			[Employee email]				,
e.Hire_Date							AS			[Employee HireDate]				,
e.dept_id							AS			[Employee Department ID]		,
d.dept_id							AS			[Department Department ID]		,
d.dept_name							AS			[Department Department Name]
FROM Employees e
FULL OUTER JOIN Departments d
ON   e.dept_id = d.dept_id
ORDER BY 1
---2. Write a SQL query to display employee ID, employee name, employee department ID, and department ID from the Departments table. Include all employees and all departments, even when there is no matching record
SELECT 
e.emp_id							AS			[Employee ID]					,
e.emp_name							AS			[Employee Name]					,
e.salary							AS			[Employee Salary]				,
e.city								AS			[Employee City]					,
e.email								AS			[Employee email]				,
e.Hire_Date							AS			[Employee HireDate]				,
e.dept_id							AS			[Employee Department ID]		,
d.dept_id							AS			[Department Department ID]		,
d.dept_name							AS			[Department Department Name]
FROM Employees e
FULL OUTER JOIN Departments d
ON   e.dept_id = d.dept_id
ORDER BY 1
---3. Write a SQL query to display all customers and their orders, including customers who have not placed any orders and orders that do not have a matching customer
SELECT 
c.customer_id						AS			[Customer ID]					,
c.customer_name						AS			[Customer Name]					,
c.city								AS			[City]							,
o.customer_id						AS			[Order Customer ID]				,
o.order_id							AS			[Order ID]						,
o.order_date						AS			[Order Date]					,
o.order_amount						AS			[Order Amount]
FROM customers c
FULL OUTER JOIN orders o
ON   c.customer_id = o.customer_id
ORDER BY 1
---4. Write a SQL query to display customer ID, customer name, order ID, and order amount using FULL OUTER JOIN
SELECT 
c.customer_id						AS			[Customer ID]					,
c.customer_name						AS			[Customer Name]					,
c.city								AS			[City]							,
o.customer_id						AS			[Order Customer ID]				,
o.order_id							AS			[Order ID]						,
o.order_date						AS			[Order Date]					,
o.order_amount						AS			[Order Amount]
FROM customers c
FULL OUTER JOIN orders o
ON   c.customer_id = o.customer_id
ORDER BY 1
---5. Write a SQL query to display all employees and departments, showing employee names and department names. Include unmatched records from both tables
SELECT 
e.emp_name							AS			[Employee Name]					,
d.dept_name							AS			[Department Name]
FROM Employees e
FULL OUTER JOIN Departments d
ON   e.dept_id = d.dept_id
ORDER BY 1
---6. Write a SQL query to display all orders and their payment details, including orders without payment records and payment records without matching orders
SELECT 
o.order_id							AS			[Order ID]						,
o.order_date						AS			[Order Date]					,
o.order_amount						AS			[Order Amount]					,
o.customer_id						AS			[Order Customer ID]				,
p.order_id							AS			[Payment Order ID]				,
p.payment_id						AS			[Payment ID]					,
p.payment_mode						AS			[Payment Mode]					,
p.payment_status					AS			[Payment Status]
FROM orders o
FULL OUTER JOIN Payments1 p
ON   o.order_id = p.order_id
ORDER BY 1

---7. Write a SQL query to identify employees who do not have a matching department and departments that do not have matching employees using FULL OUTER JOIN
SELECT 
e.emp_id							AS			[Employee ID]					,
e.emp_name							AS			[Employee Name]					,
e.salary							AS			[Employee Salary]				,
e.city								AS			[Employee City]					,
e.email								AS			[Employee email]				,
e.Hire_Date							AS			[Employee HireDate]				,
e.dept_id							AS			[Employee Department ID]		,
d.dept_id							AS			[Department Department ID]		,
d.dept_name							AS			[Department Department Name]
FROM Employees e
FULL OUTER JOIN Departments d
ON   e.dept_id = d.dept_id
WHERE d.dept_id IS NULL OR e.dept_id IS NULL
ORDER BY 1
---8. Write a SQL query to identify customers who have not placed any orders and orders that do not belong to any existing customer using FULL OUTER JOIN
SELECT 
c.customer_id						AS			[Customer ID]					,
c.customer_name						AS			[Customer Name]					,
c.city								AS			[City]							,
o.customer_id						AS			[Order Customer ID]				,
o.order_id							AS			[Order ID]						,
o.order_date						AS			[Order Date]					,
o.order_amount						AS			[Order Amount]
FROM customers c
FULL OUTER JOIN orders o
ON   c.customer_id = o.customer_id
WHERE o.customer_id IS NULL OR c.customer_id IS NULL
ORDER BY 1
---9. Write a SQL query to display all employees and departments, including unmatched records from both tables. Display employee name, department name, and department ID
SELECT 
e.emp_name							AS			[Employee Name]					,
d.dept_id							AS			[Department Department ID]		,
d.dept_name							AS			[Department Department Name]
FROM Employees e
FULL OUTER JOIN Departments d
ON   e.dept_id = d.dept_id
ORDER BY 1
---10. Write a SQL query to compare the Orders and Payments1 tables using FULL OUTER JOIN. Display all orders and payment records, including orders without payments and payments without corresponding orders
SELECT 
o.order_id							AS			[Order ID]						,
o.order_date						AS			[Order Date]					,
o.order_amount						AS			[Order Amount]					,
o.customer_id						AS			[Order Customer ID]				,
p.order_id							AS			[Payment Order ID]				,
p.payment_id						AS			[Payment ID]					,
p.payment_mode						AS			[Payment Mode]					,
p.payment_status					AS			[Payment Status]
FROM orders o
FULL OUTER JOIN Payments1 p
ON   o.order_id = p.order_id
ORDER BY 1
