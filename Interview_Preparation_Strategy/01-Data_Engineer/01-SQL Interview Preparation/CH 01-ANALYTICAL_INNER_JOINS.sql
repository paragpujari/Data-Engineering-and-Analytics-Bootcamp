-----------------------------------------------------INNER JOINS-------------------------------------------------------------------------
---1.	Display employee names along with their corresponding department names. Return only employees who have a matching department
SELECT 
e.emp_name			,
d.dept_name
FROM Employees e
INNER JOIN Departments d
ON   e.dept_id = d.dept_id
ORDER BY 2,1
/*
	Observations:

	(a.)	Every department has their employees in the increasing order of their names.
*/
---2.	Display customer names, customer cities, and their corresponding order IDs. Include only customers who have placed orders
SELECT 
c.customer_name								,
c.city										,
o.order_id
FROM customers c
INNER JOIN orders o
ON   c.customer_id = o.customer_id
ORDER BY 1
/*
		Observations:

		Each and every customer has ordered certain set of items. The items that are ordered are represented by means of order_id.
*/
---3.	Retrieve employee names, salaries, and department names for employees working in the IT department
SELECT 
e.emp_name							,
e.salary							,
d.dept_name
FROM Employees e
INNER JOIN Departments d
ON	 e.dept_id = d.dept_id
WHERE d.dept_name IN ('IT')
ORDER BY 2
/*
	Observations: 

	(a.)	Here we have obtained the list of all the employees who blong to the 'IT' department in the 
	        increasing order of salary.
*/
---4. Display customer names, order IDs, order dates, and order amounts for customers who have placed orders greater than ₹2,000
SELECT 
c.customer_name								,
o.order_id									,
o.order_date								,
o.order_amount
FROM customers c
INNER JOIN orders o
ON   c.customer_id = o.customer_id
WHERE o.order_amount > 2000
ORDER BY 1,4
/*
	Observations:

	(a.)	Each customer has bought a set of items with a certain order id and at a certain date with order amount greater than 2000
	        in the increasing order.
*/
---5.	Retrieve department names and employee names for employees working in departments having IDs 101, 102, or 103
SELECT 
d.dept_id									,
d.dept_name									,
e.emp_name
FROM Departments d
INNER JOIN Employees e
ON   d.dept_id = e.dept_id
WHERE d.dept_id IN ('101','102','103')
ORDER BY 1
/*
	Observations:

	(a.)	Here we have the list of all the employees who are working in the particular department with their
	        respective department id.
*/
---6.	Display order IDs, customer IDs, payment modes, and payment statuses for orders that have successful payments
SELECT 
o.order_id								,
o.customer_id							,
p.payment_mode							,
p.payment_status
FROM orders o
INNER JOIN Payments1 p
ON   o.order_id = p.order_id
WHERE p.payment_status = 'Success'
ORDER BY 2
/*
	Observations:

	(a.)	Here we have each customer id that has bought certain orders and each order has a successful payment
	        status with a particular payment mode.
*/
---7.	Retrieve customer names, cities, order IDs, order amounts, payment modes, and payment statuses for customers whose orders have been paid successfully using UPI
SELECT 
c.customer_name										,
c.city												,
o.order_id											,
o.order_amount										,
p.payment_mode										,
p.payment_status
FROM customers c
INNER JOIN orders o    ON c.customer_id = o.customer_id
INNER JOIN Payments1 p ON o.order_id    = p.order_id
WHERE p.payment_mode = 'UPI' AND p.payment_status = 'Success'
ORDER BY 1
/*
	Observations:

	(a.)	Here we have two customers who live in their respective cities. They bought certain items at a respective id with
			a certain order amount. The items have a successful UPI transactions.
*/
---8.	The business team wants to identify customers who have placed orders with an order amount greater than ₹3,000. Display customer names, cities, order IDs, and order amounts
SELECT 
c.customer_name							,
c.city									,
o.order_id								,
o.order_amount
FROM customers c
INNER JOIN orders o
ON   c.customer_id = o.customer_id
WHERE o.order_amount > 3000
order by 1
/*
	Observations:

	(a.)	Here we have each customers residing in their respective cities that have bought items at respective order id with their 
	        respective order amount.
*/
---9.	The management team wants to analyze orders placed by customers from Bangalore, Pune, and Hyderabad. Display customer names, cities, order IDs, and order amounts for these cities
SELECT 
c.customer_name							,
c.city									,
o.order_id								,
o.order_amount
FROM customers c
INNER JOIN orders o
ON   c.customer_id = o.customer_id
WHERE c.city IN ('Bangalore','Pune','Hyderabad')
ORDER BY 1
/*
	Observations:

	(a.)	Each customer is residing at their respective cities that have bought the items at the respective id at
	        a certain amount.
*/
---10.	The HR analytics team wants to identify active IT employees earning more than ₹1,00,000. Display employee names, salaries, department names, and department IDs
SELECT 
e.emp_name									,
e.salary									,
d.dept_id									,
d.dept_name
FROM Employees e
INNER JOIN Departments d
ON   e.dept_id = d.dept_id
WHERE e.status = 'Active' AND d.dept_name = 'IT' AND e.salary > 100000 
ORDER BY 2
/*
	Observations:

	(a.)	Here we have the list of all the employees who are working in IT department with their respective department id
	        in the increasing order of salary.
*/
