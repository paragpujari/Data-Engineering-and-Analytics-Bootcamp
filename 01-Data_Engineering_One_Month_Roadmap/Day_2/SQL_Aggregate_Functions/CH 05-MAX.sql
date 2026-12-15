-------------------------------------------------MAX---------------------------------------------------------------------------------------------------
---1.	Find the maximum salary among all employees
SELECT MAX(salary) AS Maximum_salary FROM Employees
---2.	Find the maximum salary among active employees
SELECT MAX(salary) AS Maximum_active_salary FROM Employees WHERE status IN ('Active') 
---3.	Find the maximum salary among inactive employees
SELECT MAX(salary) AS Maximum_Inactive_salary FROM Employees WHERE status IN ('Inactive')
---4.	Find the maximum salary in the IT department
SELECT MAX(salary) AS Maximum_IT_salary FROM Employees WHERE department IN ('IT') 
---5.	Find the maximum salary in the HR department
SELECT MAX(salary) AS Maximum_HR_salary FROM Employees WHERE department IN ('HR')
---6.	Find the maximum salary among employees earning less than ₹1,00,000
SELECT MAX(salary) AS Maximum_salary FROM Employees WHERE salary < 100000 
---7.	Find the latest hire date among all employees
SELECT MAX(Hire_Date) AS Latest_hire_date FROM Employees
---8.	Find the latest hire date among active employees
SELECT MAX(Hire_Date) AS Latest_hire_date FROM Employees WHERE status IN ('Active') 
---9.	Find the maximum order amount across all orders
SELECT MAX(order_amount) AS Maximum_order_amount FROM orders
---10.	Find the maximum order amount placed by customer_id 101
SELECT MAX(order_amount) AS Maximum_order_amount FROM orders where customer_id = '101' 
---11.	An HR department wants to identify the highest employee salary in its organization. Find the maximum non-NULL salary
SELECT MAX(salary) AS Maximum_salary FROM Employees WHERE salary IS NOT NULL 
---12.	Identify the most expensive product in the Products table
SELECT MAX(price) AS Expensive FROM products 
---13.	Find the maximum product price in the Electronics category
SELECT MAX(price) AS Maximum_product_price FROM products WHERE category in ('Electronics') 
---14.	An e-commerce company wants to identify its largest transaction. Find the maximum order amount across all orders
SELECT MAX(order_amount) AS Maximum_order_amount FROM orders
---15.	Find the latest order date recorded in the Orders table
SELECT MAX(order_date) AS Latest_order_date FROM orders 