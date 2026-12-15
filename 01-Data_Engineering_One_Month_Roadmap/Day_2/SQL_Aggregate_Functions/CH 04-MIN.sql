-------------------------------------------------------MIN-------------------------------------------------------------------------------------------------
---1.	Find the minimum salary among all employees
SELECT MIN(salary) AS Minimum_salary FROM Employees
---2.	Find the minimum salary among active employees
SELECT MIN(salary) AS Minimum_active_salary FROM Employees WHERE status IN ('Active')
---3.	Find the minimum salary among inactive employees
SELECT MIN(Salary) AS Minimum_inactive_salary FROM Employees WHERE status IN ('Inactive')
---4.	Find the minimum salary in the IT department
SELECT MIN(salary) AS Minimum_salary FROM Employees WHERE department IN ('IT')
---5.	Find the minimum salary in the HR department
SELECT MIN(salary) AS Minimum_salary FROM Employees WHERE department IN ('HR')
---6.	Find the minimum salary among employees earning more than ₹50,000
SELECT MIN(salary) AS Minimum_salary FROM Employees WHERE salary > 50000
---7.	Find the earliest hire date among all employees
SELECT MIN(Hire_Date) AS Earliest_hire_date FROM Employees
---8.	Find the earliest hire date among active employees
SELECT MIN(Hire_Date) AS Earliest_hire_date FROM Employees WHERE status IN ('Active')
---9.	Find the minimum order amount across all orders
SELECT MIN(order_amount) AS Minimum_order_amount FROM orders
---10.	Find the minimum order amount placed by customer_id 101
SELECT MIN(order_amount) AS Minimum_order_amount FROM orders WHERE customer_id = '101' 
---11.	An HR department wants to identify the lowest employee salary available in its records. Find the minimum non-NULL salary
SELECT MIN(salary) AS Minimum_salary FROM Employees WHERE salary IS NOT NULL
---12.	Identify the lowest-priced product available in the Products table
SELECT MIN(price) AS Minimum_price FROM products
---13.	Find the minimum product price in the Electronics category
SELECT MIN(price) AS Minimum_price FROM products WHERE category IN ('Electronics') 
---14.	An e-commerce company wants to identify its smallest transaction. Find the minimum order amount, including negative transactions
SELECT MIN(order_amount) AS Minimum_order_amount FROM orders
---15.	Find the earliest order date recorded in the Orders table
SELECT MIN(order_date) AS Earliest_order_date FROM orders