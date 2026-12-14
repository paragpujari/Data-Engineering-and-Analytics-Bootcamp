--------------------------------------------------------SELECT-------------------------------------------------------------------------------------
---1.	Write a SELECT query to retrieve all columns and records from the Employees table
SELECT * FROM Employees
---2.	Retrieve only emp_id, emp_name, department and salary columns from Employees
SELECT emp_id,emp_name,department,salary FROM Employees ORDER BY 1
---3.	Display all unique department names from Employees
SELECT DISTINCT department AS Unique_departments FROM Employees WHERE department IS NOT NULL
---4.	Retrieve the first 5 records from the Employees table
SELECT TOP 5 * FROM Employees
---5.	Display employee names, salaries and cities, and rename the output columns as Employee_Name, Annual_Salary and Location
SELECT emp_name AS Employee_Name, salary AS Annual_Salary, city as Location FROM Employees ORDER BY emp_id
---6.	Retrieve all employee records and display the results sorted by salary in descending order
SELECT * FROM Employees ORDER BY salary DESC
---7.	Display employees sorted first by department in ascending order and then by salary in descending order
SELECT * FROM Employees ORDER BY department ASC, salary DESC
---8.	Retrieve the top 3 highest-paid employees from Employees
SELECT TOP 3 * FROM Employees ORDER BY salary DESC
---9.	Retrieve all customer records and display them sorted alphabetically by customer_name
SELECT * FROM customers ORDER BY customer_name ASC
---10.	Retrieve the top 5 most expensive products from Products and display product_id, product_name, category and price
SELECT TOP 5 product_id,product_name,category,price FROM products ORDER BY price DESC
---11.	The HR team wants an employee directory. Retrieve emp_id, emp_name, department, city and email, displaying the records in alphabetical order of employee names
SELECT emp_id, emp_name, department, city,email FROM Employees ORDER BY emp_name ASC
---12.	The finance team wants to review the product catalogue. Retrieve all product details, displaying the most expensive products first
SELECT * FROM products ORDER BY price DESC
---13.	The sales team wants to review recent orders. Retrieve all order records sorted by order_date from newest to oldest
SELECT * FROM orders ORDER BY order_date DESC
---14.	The payment team wants to review payment records. Retrieve all payment details sorted by payment_id in descending order
SELECT * FROM Payments1 ORDER BY payment_id DESC
---15.	The management team wants a customer master list. Retrieve customer_id, customer_name and city, sorted first by city and then by customer_name alphabetically
SELECT customer_id,customer_name,city FROM customers ORDER BY city ASC,customer_name ASC;