--------------------------------------------------------FULL OUTER JOIN-----------------------------------------------------------------------------------
---1.	Display all employees along with their corresponding department names. Include employees who do not belong to any department and departments that do not have any employees
SELECT 
e.emp_id								,
e.emp_name								,
e.department							,
e.salary								,
e.city								    ,
e.Hire_Date								,
e.birth_date							,
d.dept_id								,
d.dept_name
FROM Employees e
FULL OUTER JOIN Departments d
ON   e.dept_id = d.dept_id
ORDER BY 1
---2.	Display all customers along with their corresponding order IDs. Include customers who have never placed an order and orders that do not have a matching customer record
SELECT 
c.customer_id							,
c.customer_name							,
c.city									,
o.order_id								,
o.order_date							,
o.order_amount
FROM customers c
FULL OUTER JOIN orders o
ON   c.customer_id = o.customer_id
ORDER BY 1
---3.	Display emp_id, emp_name, dept_id and dept_name using FULL OUTER JOIN. Include all records from both tables, even when there is no matching record
SELECT 
e.emp_id								,
e.emp_name								,
d.dept_id								,
d.dept_name
FROM Employees e
FULL OUTER JOIN Departments d
ON   e.dept_id = d.dept_id
---4.	
/*
Display the following columns:
- customer_id
- customer_name
- city
- order_id
- order_date
- order_amount
Include customers without orders and orders without matching customers
*/
SELECT 
c.customer_id							,
c.customer_name							,
c.city									,
o.order_id								,
o.order_date							,
o.order_amount
FROM customers c
FULL OUTER JOIN orders o
ON   c.customer_id = o.customer_id
ORDER BY 1
---5.	Display all records from Employees and Departments, identifying employees without a valid department and departments without employees
SELECT 
e.emp_id								,
e.emp_name								,
e.salary								,
e.city									,
e.department							,
e.Hire_Date                             ,
d.dept_id								,
d.dept_name
FROM Employees e
FULL OUTER JOIN Departments d
ON   e.dept_id = d.dept_id
ORDER BY 1
---6.	Generate a complete customer-order overview showing every customer and every order. Include unmatched records from both tables
SELECT 
c.customer_id							,
c.customer_name							,
c.city									,
o.order_id								,
o.order_date							,
o.order_amount
FROM customers c
FULL OUTER JOIN orders o
ON   c.customer_id = o.customer_id
ORDER BY 1
---7.	Display all departments with their employee details. Include departments without employees and employees whose department does not exist in the Departments table
SELECT 
d.dept_id								,
d.dept_name								,
e.emp_name								,
e.salary								,
e.status								,
e.phone_number							,
e.Hire_Date								,
e.birth_date							,
e.city									,
e.department
FROM Departments d
FULL OUTER JOIN Employees e
ON   d.dept_id = e.dept_id
ORDER BY 1
---8.	
/*
You are working on a data migration project. You need to compare Customers and Orders tables to identify:
- Customers with matching orders.
- Customers without orders.
- Orders without matching customer records.
Write a query using FULL OUTER JOIN to retrieve the complete reconciliation dataset
*/
SELECT 
c.customer_id							,
c.customer_name							,
c.city									,
o.order_id								,
o.order_date							,
o.order_amount
FROM customers c
FULL OUTER JOIN orders o
ON   c.customer_id = o.customer_id
ORDER BY 1
---9.	
/*
Your organization wants to validate employee and department master data. Use Employees and Departments to retrieve all records, including:
- Valid employee-department mappings.
- Employees with missing department information.
- Departments without employees.
- Employees linked to department IDs that do not exist in the department master table
*/
SELECT 
e.emp_id								,
e.emp_name								,
e.department							,
e.city									,
e.salary								,
e.birth_date							,
e.Hire_Date								,
e.phone_number							,
d.dept_id								,
d.dept_name
FROM Employees e
FULL OUTER JOIN Departments d
ON   e.dept_id = d.dept_id
---10.
/*
The business has two independent systems: Customer Management and Order Management. The data engineering team needs a unified dataset containing all customer and order information, including records available in only one system.

Write a FULL OUTER JOIN query to generate the unified dataset with customer details and order details
*/

SELECT 
c.customer_id							,
c.customer_name							,
c.city									,
o.order_id								,
o.order_date							,
o.order_amount
FROM customers c
FULL OUTER JOIN orders o
ON   c.customer_id = o.customer_id
ORDER BY 1