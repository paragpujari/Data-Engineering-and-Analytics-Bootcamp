----------------------------------------------------------SELECT---------------------------------------------------------------------------------------------------
---1.	Display all columns and all records from the Employees table
SELECT * FROM Employees ORDER BY 1
---2.	Display only emp_name, department and salary columns from the Employees table
SELECT emp_name,department,salary FROM Employees
---3.	Display customer_name and city from the Customers table
SELECT customer_name,city FROM customers
---4.	Display product_name, category and price from the Products table
SELECT product_name,category,price FROM products ORDER BY 2 ASC,3 DESC
---5.	Display order_id, customer_id, order_date and order_amount from the Orders table
SELECT order_id,customer_id,order_date,order_amount FROM orders ORDER BY 1
---6.	Display payment_id, order_id, payment_mode and payment_status from the Payments1 table
SELECT payment_id,order_id,payment_mode, payment_status FROM Payments1 ORDER BY 1
---7.	Display emp_id, emp_name, department, salary, city and status from the Employees table
SELECT emp_id,emp_name,department,salary,city,status FROM Employees ORDER BY 1
---8.	Generate an employee directory report displaying employee ID, employee name, department, city and email address
SELECT emp_id,emp_name,department,city,email FROM Employees
---9.	Generate a sales transaction report displaying order ID, customer ID, order date and order amount for business reporting
SELECT order_id,customer_id,order_date,order_amount FROM orders ORDER BY 1
---10.	Generate a product catalogue report displaying product ID, product name, category and product price for an e-commerce application
SELECT product_id,product_name,category,price FROM products ORDER BY 1