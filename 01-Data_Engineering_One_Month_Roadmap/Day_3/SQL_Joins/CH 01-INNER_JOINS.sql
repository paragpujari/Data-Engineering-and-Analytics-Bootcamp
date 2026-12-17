-----------------------------------------------------INNER JOIN------------------------------------------------------------------------------------------
---1.	Display employee ID, employee name, salary, department ID and department name by joining the Employees and Departments tables
SELECT e.emp_id,e.emp_name,e.salary,d.dept_id,d.dept_name
FROM Employees e
INNER JOIN Departments d
ON   e.dept_id = d.dept_id
ORDER BY 1
---2.	Display customer ID, customer name, city, order ID, order date and order amount by joining the Customers and Orders tables
SELECT c.customer_id , c.customer_name , c.city, o.order_id, o.order_date, o.order_amount
FROM customers c
INNER JOIN orders o
ON   c.customer_id = o.customer_id
ORDER BY 1,2
---3.	Display order ID, customer ID, order amount, payment ID, payment mode and payment status by joining the Orders and Payments1 tables
SELECT o.order_id, o.customer_id, o.order_amount, p.payment_id, p.payment_mode, p.payment_status
FROM orders o
INNER JOIN Payments1 p
ON   o.order_id = p.order_id
ORDER BY 1
---4.	Display employee ID, employee name, salary and department name for employees who belong to the IT department
SELECT    e.emp_id, e.emp_name, e.salary, d.dept_name
FROM	   Employees e
INNER JOIN Departments d
ON   e.dept_id = d.dept_id
WHERE d.dept_name = 'IT'
ORDER BY 1
---5.	Display customer name, customer city, order ID, order amount, payment mode and payment status by joining Customers, Orders and Payments1
SELECT     
c.customer_name			,	
c.city					,
o.order_id				,
o.order_amount			,
p.payment_mode			,
p.payment_status
FROM	   customers c
INNER JOIN orders o ON c.customer_id = o.customer_id
INNER JOIN Payments1 p ON o.order_id = p.order_id
ORDER BY 1
---6.	Display customer name, order ID, order date, order amount, payment mode and payment status for customers whose orders were paid using UPI and have a successful payment
SELECT	   
c.customer_name				,
o.order_id					,
o.order_date				,
o.order_amount				,
p.payment_mode				,
p.payment_status
FROM	   customers c
INNER JOIN orders	 o		ON   c.customer_id = o.customer_id
INNER JOIN Payments1 p      ON   o.order_id    = p.order_id
WHERE      p.payment_mode = 'UPI' AND p.payment_status = 'Success'
ORDER BY 1
---7.	Display employee name, department name and department ID for all employees whose department information matches the Departments table
SELECT 
e.emp_name			,
d.dept_name         ,
d.dept_id			
FROM Employees e
INNER JOIN Departments d
ON   e.dept_id = d.dept_id
ORDER BY 1
---8.	
/*
Generate an order payment report displaying:
- Order ID
- Customer name
- Customer city
- Order date
- Order amount
- Payment mode
- Payment status
Use the Customers, Orders and Payments1 tables
*/
SELECT 
c.customer_name,
c.city,
o.order_id,
o.order_date,
o.order_amount,
p.payment_mode,
p.payment_status
FROM 
customers c
INNER JOIN orders o ON c.customer_id = o.customer_id
INNER JOIN Payments1 p ON o.order_id = p.order_id
ORDER BY 1
---9.	Generate a customer transaction report displaying customer ID, customer name, order ID, order amount, payment mode and payment status by joining Customers, Orders and Payments1
SELECT 
c.customer_id					,
c.customer_name					,
o.order_id						,
o.order_amount					,
p.payment_mode					,
p.payment_status
FROM       customers c
INNER JOIN orders o     ON c.customer_id = o.customer_id
INNER JOIN Payments1 p  ON o.order_id = p.order_id
ORDER BY 1
---10.	
/*
An organization wants to generate an employee department mapping report.

Display employee ID, employee name, salary, city, department ID and department name by joining Employees and Departments.
*/
SELECT 
e.emp_id						,
e.emp_name						,
e.salary						,
e.city							,
d.dept_id						,
d.dept_name
FROM Employees e
INNER JOIN  Departments d
ON   e.dept_id = d.dept_id
ORDER BY 1