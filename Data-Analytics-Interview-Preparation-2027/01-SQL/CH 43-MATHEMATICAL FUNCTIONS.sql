-------------------------------------------------Mathematical Functions-------------------------------------------------------------------------------
---1. Write a SQL query to display each employee's name and salary rounded to the nearest integer using the ROUND() function
SELECT emp_name	AS [Employee Name], salary AS [Original salary], ROUND(salary,0) AS [Rounded Salary] FROM Employees WHERE emp_name IS NOT NULL AND salary IS NOT NULL
---2. Write a SQL query to display the product name, price and the next highest integer value of each product's price using the CEILING() function
SELECT product_name AS [Product Name], price AS [Product price], CEILING(price) AS [Higher product price] FROM products WHERE price IS NOT NULL
---3. Write a SQL query to display the product name, price and the next lowest integer value of each product's price using the FLOOR() function
SELECT product_name AS [Product Name], price AS [Product price],FLOOR(price) AS [Lower product price] FROM products WHERE price IS NOT NULL
---4. Write a SQL query to display the order ID, order amount and absolute value of the order amount using the ABS() function
SELECT order_id , order_amount AS [Original order amount] , ABS(order_amount) AS [Absolute order amount] FROM orders WHERE order_amount IS NOT NULL
---5. Write a SQL query to display each product's name and price rounded to 2 decimal places using the ROUND() function
SELECT product_name, price AS [original product price], ROUND(price,2) AS [Rounded product price] FROM products WHERE product_name IS NOT NULL AND price IS NOT NULL
---6. Write a SQL query to calculate the square of each employee's salary using the POWER() function. Display the employee name, salary and squared salary
SELECT emp_name AS [Employee Name], salary AS [Employee Salary], POWER(CAST(salary AS BIGINT),2) AS [Squared Employee salary] FROM Employees WHERE salary IS NOT NULL
---7. Write a SQL query to calculate the square root of each product's price using the SQRT() function. Display the product name, price and square root of the price rounded to 2 decimal places
SELECT product_name AS [Product Name],price AS [Original price],ROUND(SQRT(price),2) AS [Squared product price] FROM products WHERE price IS NOT NULL
---8. Write a SQL query to identify employees whose employee ID is divisible by 2 using the MOD() function. Display employee ID and employee name.
SELECT emp_id AS [Employee ID], emp_name AS [Employee Name] FROM Employees WHERE emp_id IS NOT NULL AND emp_id%2=0
---9.
/*
An e-commerce company wants to analyse order amount variations.

Write a SQL query to display the order ID, original order amount and absolute order amount rounded to 2 decimal places using the ABS() and ROUND() functions
*/
SELECT 
order_id					  AS [Order ID]	,
order_amount				  AS [Original order amount]			,
ROUND(ABS(order_amount),2)    AS [Rounded absolute order amount]
FROM orders WHERE order_id IS NOT NULL AND order_amount IS NOT NULL
ORDER BY 1
---10.
/*
A retail company wants to analyse product pricing.

Write a SQL query to display the product name, original price, rounded-up price and rounded-down price using the CEILING() and FLOOR() functions.
*/
SELECT 
product_name					AS	[Product Name]				,
price							AS	[Original Price]			,
CEILING(price)					AS	[Rounded up price]			,
FLOOR(price)					AS	[Rounded down price]
FROM products WHERE price IS NOT NULL
ORDER BY price