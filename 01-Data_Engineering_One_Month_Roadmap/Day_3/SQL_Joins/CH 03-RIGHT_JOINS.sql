---------------------------------------------------RIGHT JOIN---------------------------------------------------------------------------------------
---1.	Display all departments along with their corresponding employee names. Include departments even if they do not have any employees also
SELECT     d.dept_id, d.dept_name, e.emp_name
FROM	   Employees e
RIGHT JOIN Departments d
ON         e.dept_id = d.dept_id
ORDER BY 1
---2.	Display all orders along with the corresponding customer names and cities. Include all orders even if there is no matching customer record
SELECT	   
o.order_id								,
o.order_amount							,
c.customer_name						    ,
c.city
FROM	   customers c
RIGHT JOIN orders o
ON		   c.customer_id = o.customer_id
ORDER BY 1
---3.	Display all departments along with employee ID, employee name and salary. Include departments that currently have no employees also with the matching ones
SELECT 
d.dept_id								,
d.dept_name								,
e.emp_id								,
e.emp_name								,
e.salary
FROM Employees e
RIGHT JOIN Departments d
ON   e.dept_id = d.dept_id
ORDER BY 1
---3.(a.) Display all departments along with employee ID, employee name and salary. Include departments that currently have no employees only
SELECT d.dept_id, d.dept_name, e.emp_id,e.emp_name,e.salary
FROM Employees e
RIGHT JOIN Departments d
ON   e.dept_id = d.dept_id
WHERE e.dept_id IS NULL
ORDER BY 1

---4.	Find all departments that do not have any employees exclusively. Display department ID and department name
SELECT d.dept_id, d.dept_name
FROM Employees e
RIGHT JOIN Departments d
ON   e.dept_id = d.dept_id
WHERE e.dept_id IS NULL
ORDER BY 1
---5.	Display all customers who have never placed an order. Use RIGHT JOIN to identify customers without matching orders
SELECT c.customer_id, c.customer_name, c.city, o.order_id
FROM orders o
RIGHT JOIN customers c
ON   o.customer_id = c.customer_id
WHERE o.customer_id IS NULL
ORDER BY 1
---6.	Display all payment records along with their corresponding order ID, customer ID and order amount. Include all payment records even if there is no matching order
SELECT o.order_id,o.customer_id,o.order_amount,p.payment_id, p.payment_mode, p.payment_status
FROM orders o
RIGHT JOIN Payments1 p
ON   o.order_id = p.order_id
ORDER BY 1
---7.	Display all department records along with employee names, employee salaries and employee status. Include departments even if they have no matching employees
SELECT 
d.dept_id								,
d.dept_name								,
e.emp_name								,
e.salary								,
e.status								
FROM Employees e
RIGHT JOIN Departments d
ON   e.dept_id = d.dept_id
ORDER BY 1
---8.	The HR team wants a report of all departments and their employee details. Display department name, employee name, salary and employee status. Ensure departments without employees are also included
SELECT	
d.dept_name								,
e.emp_name								,
e.salary								,
e.status
FROM Employees e
RIGHT JOIN Departments d
ON   e.dept_id = d.dept_id
ORDER BY 1
---9.	The finance team wants to audit all payment records. Display payment ID, order ID, payment mode, payment status and the corresponding order amount. Include every payment record, even if its order does not exist
SELECT 
p.payment_id							,
p.order_id								,
p.payment_mode							,
p.payment_status						,
o.order_amount
FROM orders o
RIGHT JOIN Payments1 p
ON   o.order_id = p.order_id
ORDER BY 1
---10.	The HR management team wants a report showing every department and its associated employee information, including employee ID, employee name, department ID, salary and city. Include departments that currently have no employees
SELECT 
e.emp_id								,
e.emp_name								,
d.dept_id                               ,
e.salary								,
e.city
FROM Employees e
RIGHT JOIN Departments d
ON   e.dept_id = d.dept_id
ORDER BY 1