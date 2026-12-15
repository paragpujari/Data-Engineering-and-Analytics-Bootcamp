------------------------------------------------------SUM---------------------------------------------------------------------------------------------
---1.	Calculate the total salary of all employees
SELECT SUM(salary) AS Total_salary FROM Employees
---2.	Calculate the total salary paid to active employees
SELECT SUM(salary) AS Total_active_salary FROM Employees WHERE status IN ('Active')
---3.	Calculate the total salary paid to inactive employees
SELECT SUM(salary) AS Total_inactive_salary FROM Employees WHERE status IN ('Inactive')
---4.	Calculate the total salary of employees working in the IT department
SELECT SUM(salary) AS Total_IT_salary FROM Employees WHERE department IN ('IT')
---5.	Calculate the total salary of employees working in the HR department
SELECT SUM(salary) AS Total_HR_salary FROM Employees WHERE department IN ('HR')
---6.	Calculate the total salary of employees earning more than ₹1,00,000
SELECT SUM(salary) AS Total_salary FROM Employees WHERE salary > 100000
---7.	Calculate the total salary of employees hired during 2023
SELECT SUM(salary) AS Total_salary FROM Employees WHERE YEAR(Hire_Date) = '2023'
---8.	Calculate the total order amount across all orders
SELECT SUM(order_amount) AS Total_order_amount FROM orders
---9.	Calculate the total order amount for customer_id 101
SELECT SUM(order_amount) AS Total_order_amount FROM orders WHERE customer_id = '101'
---10.	Calculate the total order amount for orders placed during June 2026
SELECT SUM(order_amount) AS Total_order_amount FROM orders WHERE year(order_date) = '2026' and month(order_date) = '06'
---11.	An e-commerce company wants to calculate its total sales revenue from all orders. Calculate the sum of all order amounts.
SELECT SUM(order_amount) AS Total_order_amount FROM orders
---12.	Calculate the total value of orders placed by customer_id 102
SELECT SUM(order_amount) AS Total_order_amouint FROM orders WHERE customer_id = '102'
---13.	Calculate the total amount of all successful payments' corresponding order amounts using the Orders table's order_amount column only, without combining tables (Use the Orders table and its available order records as the data source.)
SELECT SUM(order_amount) AS Total_successful_payments_amount FROM orders WHERE order_id IN (SELECT order_id FROM Payments1 WHERE payment_status = 'Success')
---14.	Calculate the total inventory value of all products by summing their prices
SELECT SUM(price) AS Total_inventory_value FROM products
---15.	A company wants to measure its net order value, including negative order amounts. Calculate the total order amount without excluding negative values
SELECT SUM(order_amount) AS Total_order_amount FROM orders
