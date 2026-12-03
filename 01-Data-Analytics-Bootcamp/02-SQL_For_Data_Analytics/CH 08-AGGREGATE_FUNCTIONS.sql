--------------------------------------------------------AGGREGATE FUNCTIONS----------------------------------------------------------------------------
---1.	Write an SQL query to find the total number of employees in the Employees table using an aggregate function
SELECT COUNT(1) AS Total_employees FROM Employees
---2.	Write an SQL query to calculate the total salary of all employees in the Employees table
SELECT SUM([salary]) AS Total_salary FROM Employees
---3.	Write an SQL query to find the highest and lowest product price from the Products table
SELECT MIN([price]) AS Lowest_product_price, MAX([price]) AS Highest_product_price FROM products
---4.	Write an SQL query to calculate the average salary of employees from the Employees table
SELECT AVG([salary]) AS Average_salary FROM Employees
---5.	Write an SQL query to find the total number of customers in the Customers table
SELECT COUNT(1) AS Total_customers FROM customers
---6.	Write an SQL query to calculate the total order amount from the Orders table
SELECT SUM([order_amount]) AS Total_order_amount FROM orders
---7.	Write an SQL query to find the highest order amount from the Orders table
SELECT MAX([order_amount]) AS Highest_order_amount FROM orders
---8.	Your company wants to know its total salary expenditure. Write an SQL query to calculate the total salary paid to employees from the Employees table
SELECT SUM([salary]) AS Total_salary FROM Employees
---9.	An e-commerce company wants to calculate its average product price. Write an SQL query to find the average price of all products from the Products table
SELECT AVG([price]) AS Average_product_price FROM products
---10.	The finance team wants to analyze payment records. Write an SQL query to calculate the total number of payment records in the Payments1 table and the total number of successful payments using aggregate functions
;with cte1 as(
SELECT COUNT(1) AS Total_payments FROM Payments1
),cte2 as(
SELECT COUNT(1) AS Total_successful_payments FROM Payments1 WHERE payment_status = 'Success'
)
SELECT *
FROM cte1 a
CROSS JOIN cte2 b
---11.	Write an SQL query to count the number of employees whose email is not NULL using an aggregate function
SELECT COUNT(1) AS Total_employees FROM Employees WHERE email IS NOT NULL
---12.	Write an SQL query to find the minimum salary among employees whose salary is greater than 60,000, excluding NULL salary values
SELECT MIN([salary]) AS Minimum_salary FROM Employees WHERE salary > 60000 and salary IS NOT NULL 
---13.	Write an SQL query to calculate the total revenue generated from orders placed by customer ID 101
SELECT SUM([order_amount]) AS Total_revenue FROM orders WHERE customer_id = '101'
---14.	Write an SQL query to find the average order amount from the Orders table
SELECT AVG([order_amount]) AS Average_order_amount FROM orders
---15.	The HR team wants to analyze employee salaries. Write an SQL query to calculate the total salary, average salary, minimum salary, and maximum salary using aggregate functions
SELECT SUM([salary]) AS Total_salary,AVG([salary]) AS Average_salary, MIN([salary]) AS Minimum_salary, MAX([salary]) AS Maximum_salary
FROM Employees