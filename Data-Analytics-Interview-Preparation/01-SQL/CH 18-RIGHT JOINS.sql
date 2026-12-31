---------------------------------------------------RIGHT JOIN--------------------------------------------------------------------------------
---1.	Write a SQL query to display employee ID, employee name, department ID, and department name. Include all departments, even if no employees belong to them
SELECT 
e.emp_id								AS				[Employee ID]							,
e.emp_name								AS				[Employee Name]							,
d.dept_id								AS				[Department ID]							,
d.dept_name								AS				[Department Name]
FROM Employees e
RIGHT JOIN Departments d
ON   e.dept_id = d.dept_id
ORDER BY 3
---2. Write a SQL query to display all department names along with the employee names working in each department. Include departments also that have no employees
SELECT 
d.dept_name								AS				[Department Name]						,
e.emp_name								AS				[Employeee  Name]
FROM 
Employees e
RIGHT JOIN Departments d
ON   e.dept_id = d.dept_id
ORDER BY 1
---3. Write a SQL query to display department ID, department name, and employee salary. Include all departments, even if no employees are assigned to them
SELECT 
d.dept_id								AS				[Department ID]							,
d.dept_name								AS				[Department Name]						,
e.salary								AS				[Employee Salary]
FROM Employees e
RIGHT JOIN Departments d
ON   e.dept_id = d.dept_id
ORDER BY 1
---4. Write a SQL query to display department name, employee name, and employee city. Include all departments regardless of whether employees belong to them
SELECT 
d.dept_name								AS				[Department Name]						,
e.emp_name								AS				[Employee   Name]						,
e.city									AS				[Employee   City]
FROM Employees e
RIGHT JOIN Departments d
ON   e.dept_id = d.dept_id
ORDER BY 1
---5. Write a SQL query to display department name and employee status. Include all departments, even if no employees are associated with them.
SELECT 
d.dept_name								AS				[Department Name]						,
e.status								AS				[Employee   Status]
FROM Employees e
RIGHT JOIN Departments d
ON   e.dept_id = d.dept_id
ORDER BY 1
---6. Write a SQL query to display department ID, department name, and employee hire date. Include all departments, even if they have no employees
SELECT 
d.dept_id								AS				[Department ID]							,
d.dept_name								AS				[Department Name]						,
e.Hire_Date								AS				[Employee Hire Date]
FROM Employees e
RIGHT JOIN Departments d
ON   e.dept_id = d.dept_id
ORDER BY 1
---7. Write a SQL query to display department name, employee name, and employee email. Include all departments, even if no employee email is available
SELECT 
d.dept_name								AS				[Department Name]						,
e.emp_name								AS				[Employee   Name]						,
e.email									AS				[Employee   Email]
FROM Employees e
RIGHT JOIN Departments d
ON   e.dept_id = d.dept_id
ORDER BY 1
---8. Write a SQL query to display all departments along with their corresponding employee IDs. Ensure that departments without employees are also displayed
SELECT 
d.dept_id								AS				[Department  ID]						,
d.dept_name								AS				[Department  Name]						,
e.emp_id								AS				[Employee   ID]
FROM Employees e
RIGHT JOIN Departments d
ON   e.dept_id = d.dept_id
ORDER BY 1
---9. Write a SQL query to display customer ID, customer name, order ID, and order amount. Include all orders, even if a matching customer does not exist
SELECT 
c.customer_id							AS				[Customer ID]							,
c.customer_name							AS				[Customer Name]							,
o.order_id								AS				[Order ID]								,
o.order_amount							AS				[Order Amount]
FROM customers c
RIGHT JOIN orders o
ON   c.customer_id = o.customer_id
ORDER BY 1
---10. Write a SQL query to display customer name, customer city, and order date. Include all orders, even if the customer details are unavailable
SELECT 
c.customer_name							AS				[Customer Name]							,
c.city									AS				[Customer city]							,
o.order_date							AS				[Order Date]
FROM
customers c
RIGHT JOIN orders o
ON   c.customer_id = o.customer_id
ORDER BY 1
---11. Write a SQL query to display customer name, order ID, and order amount. Include all orders regardless of whether a matching customer exists
SELECT 
c.customer_name							AS				[Customer Name]							,
o.order_id								AS				[Order	  ID]							,
o.order_amount							AS				[Order    Amount]
FROM customers c
RIGHT JOIN orders o ON
c.customer_id = o.customer_id
ORDER BY 1
---12. Write a SQL query to display customer ID, customer name, and order date. Include all orders, even if the corresponding customer record is missing
SELECT 
c.customer_id							AS				[Customer  ID]							,
c.customer_name							AS				[Customer  Name]						,
o.order_date							AS				[Order     Date]
FROM customers c
RIGHT JOIN orders o
ON   c.customer_id = o.customer_id
ORDER BY 1
---13. Write a SQL query to display customer name, order ID, and order date. Ensure that every order is included in the result
SELECT 
c.customer_name							AS				[Customer Name]							,
o.order_id								AS				[Order    ID]							,
o.order_date							AS				[Order    Date]
FROM customers c
RIGHT JOIN orders o
ON   c.customer_id = o.customer_id
ORDER BY 1
---14. Write a SQL query to display order ID, order amount, payment ID, and payment mode. Include all payment records, even if a matching order does not exist
SELECT 
o.order_id								AS				[order ID]								,
o.order_amount							AS				[order amount]							,
p.payment_id							AS				[Payment ID]							,
p.payment_mode							AS				[Payment Mode]
FROM orders o
RIGHT JOIN Payments1 p
ON    o.order_id = p.order_id
ORDER BY 3
---15. Write a SQL query to display order ID, order date, payment mode, and payment status. Include all payment records
SELECT 
o.order_id								AS				[Order ID]								,
o.order_date							AS				[Order Date]							,
p.payment_mode							AS				[Payment Mode]							,
p.payment_status						AS				[Payment Status]
FROM orders o
RIGHT JOIN Payments1 p
ON   o.order_id = p.order_id
ORDER BY 3
---16. Write a SQL query to display payment ID, payment mode, and order amount. Include all payments, even if the corresponding order details are unavailable
SELECT 
p.payment_id						    AS				[Payment ID]							,
p.payment_mode							AS				[Payment Mode]							,
o.order_amount							AS				[Order   Amount]
FROM orders o
RIGHT JOIN Payments1 p
ON   o.order_id = p.order_id
ORDER BY 1
---17. Write a SQL query to display order ID, customer ID, payment ID, and payment status. Include all payment records, even if a matching order does not exist
SELECT 
o.order_id								AS				[order ID]								,
o.customer_id							AS				[customer ID]							,
p.payment_id							AS				[Payment ID]							,
p.payment_status						AS				[Payment status]
FROM orders o
RIGHT JOIN Payments1 p
ON   o.order_id = p.order_id
ORDER BY 3
---18. Write a SQL query to display all department IDs and employee hire dates. Include all departments, even if no employees have been hired in them
SELECT 
d.dept_id								AS				[department ID]							,
e.Hire_Date								AS				[Employee Hire Date]
FROM Employees e
RIGHT JOIN Departments d
ON   e.dept_id = d.dept_id
ORDER BY 1
---19. Write a SQL query to display employee name, department name, and department ID. Include all departments, even if they do not have employees
SELECT 
e.emp_name								AS				[Employee Name]							,
d.dept_name								AS				[Department Name]						,
d.dept_id								AS				[Department ID]
FROM Employees e
RIGHT JOIN Departments d
ON   e.dept_id = d.dept_id
ORDER BY 3
---20. Write a SQL query to display customer name, customer city, order ID, and order amount. Include every order in the result, even if the corresponding customer does not exist
SELECT 
c.customer_name							AS				[Customer Name]							,
c.city									AS				[Customer City]							,
o.order_id								AS				[Order    ID]							,
o.order_amount							AS				[Order    Amount]
FROM customers c
RIGHT JOIN orders o
ON   c.customer_id = o.customer_id
ORDER BY 3