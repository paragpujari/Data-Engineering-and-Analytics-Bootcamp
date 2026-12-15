---------------------------------------------------------AVERAGE-----------------------------------------------------------------------------------
---1.	Calculate the average salary of all employees
SELECT AVG(salary) AS Average_salary FROM Employees
---2.	Calculate the average salary of active employees
SELECT AVG(salary) AS Average_active_salary FROM Employees WHERE status IN ('Active')
---3.	Calculate the average salary of inactive employees
SELECT AVG(salary) AS Average_inactive_salary FROM Employees WHERE status IN ('Inactive')
---4.	Calculate the average salary of IT employees
SELECT AVG(salary) AS Average_IT_salary FROM Employees WHERE department IN ('IT')
---5.	Calculate the average salary of HR employees
SELECT AVG(salary) AS Average_HR_salary FROM Employees WHERE department IN ('HR')
---6.	Calculate the average salary of employees earning more than ₹1,00,000
SELECT AVG(salary) AS Average_salary FROM Employees WHERE salary > 100000
---7.	Calculate the average salary of employees hired during 2023
SELECT AVG(salary) AS Average_hireyear_salary FROM Employees WHERE YEAR(Hire_Date) = '2023'
---8.	Calculate the average order amount across all orders
SELECT AVG(order_amount) AS Average_order_amount FROM orders
---9.	Calculate the average order amount placed by customer_id 101
SELECT AVG(order_amount) AS Average_order_amount FROM orders WHERE customer_id = '101'
---10.	Calculate the average order amount for orders placed during June 2026
SELECT AVG(order_amount) AS Average_order_amount FROM orders WHERE YEAR(order_date) = '2026' and MONTH(order_date) = '06'
---11.	An HR department wants to identify its average employee compensation. Calculate the average salary of all employees whose salary is available
SELECT AVG(salary) AS Average_salary FROM Employees WHERE salary IS NOT NULL
---12.	Calculate the average order value for all orders, including orders with negative amounts
SELECT AVG(order_amount) AS Average_order_amount FROM orders 
---13.	Calculate the average price of products in the Electronics category
SELECT AVG(price) AS Average_price FROM products WHERE category IN ('Electronics')
---14.	Calculate the average price of all products available in the Products table
SELECT AVG(price) AS Average_product_price FROM Products
---15.	A business wants to understand the average transaction value for customer_id 102. Calculate the average order amount for this customer
SELECT AVG(order_amount) AS Average_order_amount FROM orders WHERE customer_id = '102'