-----------------------------------------------------------AGGREGATION FUNCTIONS--------------------------------------------------------------------------

---------------------------------------------------COUNT------------------------------------------------------------
---1.	Write a SQL query to count the total number of employees in the Employees table
SELECT COUNT(1) AS Total_employees FROM Employees
---2.	Write a SQL query to count the total number of customers in the Customers table
SELECT COUNT(1) AS Total_customers FROM customers
---3.	Write a SQL query to count the total number of orders in the Orders table
SELECT COUNT(1) AS Total_orders FROM orders
---4.	Write a SQL query to count the total number of products available in the Products table
SELECT COUNT(1) AS Total_products FROM products
---5.	Write a SQL query to count the number of employees who have a non-NULL salary
SELECT COUNT(1) AS Total_employees FROM Employees WHERE salary IS NOT NULL
---6.	Write a SQL query to count the number of employees who have a NULL department
SELECT COUNT(1) AS Total_employees FROM Employees WHERE department IS NULL
---7.	Write a SQL query to count the number of orders placed by customer ID 101
SELECT COUNT(1) AS Total_orders FROM orders WHERE customer_id = '101'
---8.	A company wants to know how many employees are currently Active. Write a SQL query to count the Active employees
SELECT COUNT(1) AS Total_active_employees FROM Employees WHERE status IN ('Active')
---9.	An e-commerce company wants to know how many payments have been successfully completed. Write a SQL query to count payments with payment status 'Success'
SELECT COUNT(1) AS Total_successful_payments FROM Payments1 WHERE payment_status = 'Success'
---10.	A company wants to identify how many orders have a negative order amount. Write a SQL query to count such orders
SELECT COUNT(1) AS Total_orders FROM orders WHERE order_amount < 0

---------------------------------------------------SUM------------------------------------------------------------
---1.	Write a SQL query to calculate the total salary of all employees
SELECT SUM(salary) AS Total_salary FROM Employees
---2.	Write a SQL query to calculate the total order amount from the Orders table
SELECT SUM(order_amount) AS Total_order_amount FROM orders
---3.	Write a SQL query to calculate the total price of all products
SELECT SUM(price) AS Total_price FROM products
---4.	Write a SQL query to calculate the total salary of employees belonging to the IT department
SELECT SUM(salary) AS Total_salary FROM Employees WHERE department = 'IT'
---5.	Write a SQL query to calculate the total order amount placed by customer ID 101
SELECT SUM(order_amount) AS Total_order_amount FROM orders WHERE customer_id = '101'
---6.	Write a SQL query to calculate the total order amount for orders placed during June 2026
SELECT SUM(order_amount) AS Total_order_amount FROM orders WHERE order_date >= '2026-06-01' AND order_date <= '2026-06-30'
---7.	Write a SQL query to calculate the total order amount for orders where the order amount is greater than 1,000
SELECT SUM(order_amount) AS Total_order_amount FROM orders WHERE order_amount > 1000
---8.	An HR department wants to calculate the total salary expenditure for all Active employees. Write a SQL query to calculate it
;with cte as(
SELECT *,ISNULL(salary,0) as new_salary FROM Employees WHERE status IN ('Active')
)
SELECT SUM(new_salary) AS Total_salary_expenditure FROM cte
---9.	An e-commerce company wants to calculate its total successful payment-related order amount. Write a SQL query to calculate the total order amount for successfully paid orders using the Orders table and Payments1 table
SELECT SUM(o.order_amount) AS Total_successful_order_amount
FROM orders o
INNER JOIN Payments1 p
ON   o.order_id = p.order_id
WHERE p.payment_status = 'Success'
---10.	A business wants to calculate its total revenue from orders placed in July 2026. Write a SQL query to calculate the total order amount for July 2026
SELECT SUM(order_amount) AS Total_order_amount FROM orders WHERE order_date >= '2026-07-01' AND order_date <= '2026-07-31'


----------------------------------------------AVERAGE------------------------------------------------------------
---1. Write a SQL query to calculate the average salary of all employees
SELECT AVG(salary) AS Average_salary FROM Employees
---2. Write a SQL query to calculate the average order amount from the Orders table
SELECT AVG(order_amount) AS Average_order_amount FROM orders
---3. Write a SQL query to calculate the average price of all products
SELECT AVG(price) AS Average_price FROM products
---4. Write a SQL query to calculate the average salary of employees belonging to the IT department
SELECT AVG(salary) AS Average_salary FROM Employees WHERE department IN ('IT')
---5. Write a SQL query to calculate the average order amount placed by customer ID 101
SELECT AVG(order_amount) AS Average_order_amount FROM orders WHERE customer_id = '101'
---6. Write a SQL query to calculate the average salary of Active employees
SELECT AVG(salary) AS Average_salary FROM Employees WHERE status = 'Active'
---7. Write a SQL query to calculate the average product price for products belonging to the Electronics category
SELECT AVG(price) AS Average_product_price FROM products WHERE category IN ('Electronics')
---8. An HR department wants to identify the average salary of employees earning more than ₹75,000. Write a SQL query to calculate it
SELECT AVG(salary) AS Average_salary FROM Employees WHERE salary > 75000
---9. An e-commerce company wants to calculate the average order value for orders placed during June 2026. Write a SQL query to calculate it
SELECT AVG(order_amount) AS Average_order_amount FROM orders WHERE order_date >= '2026-06-01' AND order_date <= '2026-06-30'
---10. A business wants to understand its average successful transaction amount. Write a SQL query to calculate the average order amount for successfully paid orders using the Orders and Payments1 tables
SELECT AVG(o.order_amount) AS Average_order_amount
FROM orders o
INNER JOIN Payments1 p
ON   o.order_id = p.order_id
WHERE p.payment_status = 'Success'


------------------------------------------------MAX--------------------------------------------------------------------
---1. Write a SQL query to find the highest salary among all employees
SELECT MAX(salary) AS Maximum_salary FROM Employees
---2. Write a SQL query to find the highest order amount in the Orders table
SELECT MAX(order_amount) AS Maximum_order_amount FROM orders
---3. Write a SQL query to find the highest product price in the Products table
SELECT MAX(price) AS Highest_price FROM products
---4. Write a SQL query to find the highest salary among employees belonging to the IT department
SELECT MAX(salary) AS Highest_salary FROM Employees WHERE department IN ('IT')
---5. Write a SQL query to find the highest order amount placed by customer ID 101
SELECT MAX(order_amount) AS Highest_order_amount FROM orders WHERE customer_id = '101'
---6. Write a SQL query to find the latest employee hire date from the Employees table
SELECT MAX(Hire_Date) AS Latest_hire_date FROM Employees
---7. Write a SQL query to find the highest-priced product belonging to the Electronics category
SELECT MAX(price) AS Maximum_price FROM products WHERE category IN ('Electronics')
---8. An HR department wants to identify the highest salary paid to an Active employee. Write a SQL query to find it.
SELECT MAX(salary) AS Highest_salary FROM Employees WHERE status = 'Active'
---9. An e-commerce company wants to identify the highest successful order amount. Write a SQL query using the Orders and Payments1 tables.
SELECT MAX(o.order_amount) AS Highest_successful_amount
FROM orders o
INNER JOIN Payments1 p
ON   o.order_id = p.order_id
WHERE p.payment_status = 'Success'
---10. A business wants to identify its highest-value order placed during July 2026. Write a SQL query to find the maximum order amount for that month.
SELECT MAX(order_amount) AS Highest_order_amount FROM orders WHERE order_date >= '2026-07-01' AND order_date <= '2026-07-31'

--------------------------------------------------MIN--------------------------------------------------------------------
---1. Write a SQL query to find the lowest salary among all employees
SELECT MIN(salary) AS Lowest_Salary FROM Employees
---2. Write a SQL query to find the lowest order amount in the Orders table
SELECT MIN(order_amount) AS Lowest_order_amount FROM orders
---3. Write a SQL query to find the lowest product price in the Products table
SELECT MIN(price) AS Lowest_price FROM products
---4. Write a SQL query to find the lowest salary among employees belonging to the IT department
SELECT MIN(salary) AS Lowest_salary FROM Employees WHERE department IN ('IT')
---5. Write a SQL query to find the lowest order amount placed by customer ID 101
SELECT MIN(order_amount) AS Lowest_order_amount FROM orders WHERE customer_id = '101'
---6. Write a SQL query to find the earliest employee hire date from the Employees table
SELECT MIN(Hire_Date) AS Earliest_hire_date FROM Employees
---7. Write a SQL query to find the lowest-priced product belonging to the Electronics category
SELECT MIN(price) AS Lowest_price FROM products WHERE category IN ('Electronics')
---8. An HR department wants to identify the lowest salary paid to an Active employee. Write a SQL query to find it
SELECT MIN(salary) AS Lowest_salary FROM Employees WHERE status IN ('Active')
---9. An e-commerce company wants to identify the lowest successful order amount. Write a SQL query using the Orders and Payments1 tables
SELECT MIN(o.order_amount) AS Lowest_successful_order_amount
FROM orders o
INNER JOIN Payments1 p
ON   o.order_id = p.order_id
WHERE p.payment_status = 'Success'
---10. A business wants to identify its lowest-value order placed during July 2026. Write a SQL query to find the minimum order amount for that month
SELECT MIN(order_amount) AS Lowest_order_amount FROM orders WHERE order_date >= '2026-07-01' AND order_date <= '2026-07-31'
