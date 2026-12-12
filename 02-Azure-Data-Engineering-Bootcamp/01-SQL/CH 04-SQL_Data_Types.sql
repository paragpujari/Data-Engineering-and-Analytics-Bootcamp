------------------------------------------------------SQL Data Types------------------------------------------------------------------------------------
---1.	Write a SQL query to retrieve the data type of every column in the Employees table
SELECT TABLE_NAME,COLUMN_NAME,DATA_TYPE FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_NAME = 'Employees'
---2.	Write a SQL query to display employee IDs as integers and employee names as VARCHAR values using appropriate data type conversion
SELECT CONVERT(INT,emp_id) AS emp_id,CONVERT(VARCHAR,emp_name) as emp_name FROM Employees ORDER BY 1
---3.	Retrieve employee names, salaries, and hire dates. Convert the salary into a DECIMAL value with two digits after the decimal point
SELECT emp_name,ISNULL(CONVERT(NUMERIC(10,2),salary),0) as salary,Hire_Date FROM Employees ORDER BY 1
---4.	Write a SQL query to convert the Hire_Date column into a DATE data type and display it in the result
SELECT  emp_id,emp_name,CONVERT(DATE,Hire_Date) AS Hire_Date FROM Employees ORDER BY 1
---5.	Retrieve employee names and their birth dates. Calculate and display birth dates in the YYYY-MM-DD format
SELECT emp_name,CONVERT(VARCHAR(20),birth_date,23) as birth_date FROM Employees
---6.	Write a SQL query to convert employee salaries from their existing data type into DECIMAL(10,2)
SELECT emp_id,emp_name,CONVERT(DECIMAL(10,2),salary) AS salary FROM Employees ORDER BY 1
---7.	Retrieve order IDs and order amounts. Convert order amounts into an INTEGER data type and display the results
SELECT order_id,CONVERT(INT,order_amount) as order_amount FROM orders ORDER BY 1
---8.	Write a SQL query to convert customer IDs into VARCHAR values and display them along with customer names
SELECT CONVERT(VARCHAR(20),customer_id) AS customer_id, customer_name FROM customers ORDER BY 1
---9.	Retrieve employee names and hire dates. Display hire dates in the DD-MM-YYYY format using appropriate SQL conversion functions
SELECT emp_name,CONVERT(VARCHAR(20),Hire_Date,105) AS Hire_Date FROM Employees ORDER BY 1
---10.	Write a SQL query to identify columns in the Products table that use numeric data types and retrieve their data type information
SELECT * FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_NAME = 'Products' AND DATA_TYPE IN ('int','decimal')
---11.	The finance team wants all product prices displayed with exactly two decimal places. Write a SQL query to convert product prices into DECIMAL(12,2)
SELECT product_id,product_name,CONVERT(DECIMAL(12,2),price) AS price FROM products ORDER BY 1
---12.	The HR team receives employee data where salary values may need to be converted into numeric format. Write a SQL query using an appropriate safe conversion function to handle invalid salary values without failing the entire query
SELECT emp_id, emp_name,TRY_CONVERT(NUMERIC(10,2),salary) AS salary FROM Employees ORDER BY 1
---13.  The sales team wants to compare order dates with a user-provided date value stored as VARCHAR. Write a SQL query to convert the VARCHAR value into DATE and retrieve matching orders
DECLARE @order_date VARCHAR(20) = '2026-06-01'
SELECT * FROM orders WHERE order_date = CONVERT(DATE,@order_date) order by 1
---14.  The reporting team wants to combine employee IDs and employee names into a single column. Write a SQL query that converts employee IDs into VARCHAR before combining them with employee names
SELECT emp_id,CONCAT(CONVERT(VARCHAR(20),emp_id),' ',emp_name) AS new_name FROM Employees ORDER BY 1
---15.  The inventory team wants to store product prices with a maximum of 12 digits, including 2 decimal places. Write a SQL statement to create a new table named Product_Inventory with appropriate data types for product ID, product name, category, and price
DROP TABLE IF EXISTS Product_Inventory;

CREATE TABLE Product_Inventory(
product_ID		INT				,
product_name	VARCHAR(20)		,
category		VARCHAR(20)		,
price			DECIMAL(12,2)
)

SELECT * FROM Product_Inventory