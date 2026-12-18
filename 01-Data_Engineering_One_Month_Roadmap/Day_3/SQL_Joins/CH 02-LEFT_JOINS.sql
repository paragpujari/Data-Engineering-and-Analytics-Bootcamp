-------------------------------------------------------LEFT JOIN---------------------------------------------------------------------------------------
---1.	Display all employees along with their corresponding department names. Include employees even if they are not assigned to any department
SELECT e.emp_id, e.emp_name,e.department,d.dept_name
FROM Employees e
LEFT JOIN Departments d
ON   e.dept_id = d.dept_id
ORDER BY 1
---2.	Display all customers along with their order IDs and order amounts. Include all those customers who have never placed an order also.
SELECT c.customer_id, c.customer_name, c.city, o.order_id, o.order_amount
FROM customers c
LEFT JOIN orders o
ON   c.customer_id = o.customer_id
ORDER BY 1
---3.	Display all departments along with employee names. Include all those departments that currently have no employees also
SELECT d.dept_id , d.dept_name, e.emp_name
FROM Departments d
LEFT JOIN Employees e
ON   d.dept_id = e.dept_id
ORDER BY 1
---4.	Find all customers who have never placed an order. Display their customer ID, customer name and city
SELECT c.customer_id, c.customer_name, c.city
FROM customers c
LEFT JOIN orders o
ON   c.customer_id = o.customer_id
WHERE o.customer_id IS NULL
ORDER BY 1
---5.	Display employees whose department ID does not have a matching record in the Departments table. Include employee ID, employee name and department ID
SELECT e.emp_id, e.emp_name, e.dept_id
FROM Employees e
LEFT JOIN Departments d
ON   e.dept_id = d.dept_id
WHERE d.dept_id IS NULL
ORDER BY 1
---6.	Display all orders along with their payment ID, payment mode and payment status. Include orders that do not have any corresponding payment record also
SELECT o.order_id, o.customer_id, o.order_date, o.order_amount, p.payment_id, p.payment_mode, p.payment_status
FROM orders o
LEFT JOIN Payments1 p
ON   o.order_id = p.order_id
ORDER BY 1

---7.	Display all customers along with their individual order IDs and order amounts. Include all those customers who have not placed any orders also
SELECT c.customer_id, c.customer_name, c.city, o.order_id, o.order_amount
FROM customers c
LEFT JOIN orders o
ON   c.customer_id = o.customer_id
ORDER BY 1
---8.	The HR team wants to identify departments that currently have no employees. Display the department ID and department name for such departments that are missing in the employees table
SELECT d.dept_id , d.dept_name
FROM Departments d
LEFT JOIN Employees e
ON   d.dept_id = e.dept_id
WHERE e.dept_id IS NULL
ORDER BY 1
---9.	The finance team wants to identify orders that either have a Pending payment status or do not have any corresponding payment record. Display order ID, customer ID, order amount, payment ID and payment status
SELECT o.order_id, o.customer_id, o.order_amount, p.payment_id, p.payment_mode, p.payment_status
FROM orders o
LEFT JOIN Payments1 p
ON o.order_id = p.order_id
WHERE p.payment_status IN ('Pending') OR p.order_id IS NULL
ORDER BY 1
---10.	Generate a report showing all customers, their order IDs, order amounts, payment modes and payment statuses. Include customers who have never placed orders also and orders that do not have payment records also include all with the matching ones
SELECT c.customer_id, c.customer_name, c.city, o.order_id, o.order_amount, p.payment_mode, p.payment_status
FROM customers c
LEFT JOIN orders o    ON c.customer_id = o.customer_id
LEFT JOIN Payments1 p ON o.order_id    = p.order_id
ORDER BY 1