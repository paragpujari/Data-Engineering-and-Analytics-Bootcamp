-------------------------------------------------------SELECT Statements--------------------------------------------------------------------------------------
---1.	Retrieve employee names, departments, and salaries of all employees. Display the results in descending order of salary
SELECT emp_name,department,salary FROM Employees ORDER BY salary DESC
---2.	Retrieve all employees who belong to the IT department and have an Active status
SELECT * FROM Employees WHERE department = 'IT' AND status = 'Active' ORDER BY salary
---3.	Display customer names and cities for customers who belong to either Delhi, Mumbai, Bangalore, or Hyderabad
SELECT customer_name,city FROM customers WHERE city IN ('Delhi','Mumbai','Bangalore','Hyderabad')
---4.	Retrieve employee details of employees whose salaries are between ₹60,000 and ₹1,50,000. Display employee name, department, salary, and city
SELECT emp_name,department,salary,city FROM Employees WHERE salary BETWEEN 60000 AND 150000 ORDER BY salary
---5.	Display employee names, salaries, department IDs, and department names by combining the Employees and Departments tables
SELECT e.emp_name,e.salary,e.dept_id,d.dept_name
FROM Employees e
JOIN Departments d
ON   e.dept_id = d.dept_id
ORDER BY 1,3
---6.	Retrieve customer names, order IDs, order dates, and order amounts for all customers who have placed orders. Display the highest order amount first
SELECT c.customer_name,o.order_id,o.order_date,o.order_amount
FROM customers c
JOIN orders o
ON   c.customer_id = o.customer_id
ORDER BY o.order_amount DESC
---7.	Retrieve employee names, departments, salaries, and email addresses for employees whose department, salary, or email information is missing
SELECT * FROM Employees WHERE (department IS NULL) OR (salary IS NULL) OR (email IS NULL) ORDER BY salary
---8.   
/*
Generate an employee directory containing:
- Employee name
- Department name
- Salary
- City
- Hire date
Include all employees, even if their department information is missing
*/
SELECT 
e.emp_name				AS		[Employee Name]				,
d.dept_name				AS		[Department Name]			,
e.salary				AS		[Salary]					,
e.city					AS		[City]						,
e.Hire_Date				AS		[Hire Date]
FROM Employees e
LEFT JOIN     Departments d
ON            e.dept_id = d.dept_id
ORDER BY 1
---9.	
/*
Customer Payment Report

Generate a customer payment report displaying:
- Customer name
- Order ID
- Order amount
- Payment ID
- Payment mode
- Payment status
Include all orders, even if they do not have a corresponding payment record.
*/
SELECT 
c.customer_id			AS  [Customer ID]					,
c.customer_name			AS	[Customer name]					,
o.order_id				AS	[Order ID]						,
o.order_amount			AS	[Order amount]					,
p.payment_id			AS	[Payment ID]					,
p.payment_mode			AS	[Payment mode]					,
p.payment_status		AS	[Payment status]
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
LEFT JOIN Payments1 p ON o.order_id = p.order_id
ORDER BY c.customer_id,p.payment_id
---10.	
/*
Generate a report displaying:
- Employee name
- Department name
- Salary
- Employee city
- Employee status
Include only Active employees working in IT, HR, or Finance departments whose salaries are greater than ₹75,000
*/
SELECT 
e.emp_name													,
d.dept_name													,
e.salary													,
e.city														,
e.status
FROM Employees e
JOIN Departments d
ON e.dept_id = d.dept_id
WHERE e.status = 'Active' AND d.dept_name IN ('IT','HR','Finance') AND e.salary > 75000
ORDER BY 1,3

SELECT 
emp_name	                                               ,
department												   ,
salary													   ,
city													   ,
status
FROM Employees WHERE status = 'Active' AND department IN ('IT','HR','Finance')
AND salary > 75000 
ORDER BY 
1,3
