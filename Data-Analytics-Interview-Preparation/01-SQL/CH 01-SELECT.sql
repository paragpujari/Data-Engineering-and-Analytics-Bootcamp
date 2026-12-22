-----------------------------------------------------------------SELECT-----------------------------------------------------------------------------------
---1.	Write a SQL query to retrieve all columns and records from the Employees table
SELECT * FROM Employees
---2.	Write a SQL query to display only emp_name, department and salary of all employees
SELECT emp_name, department,salary FROM Employees
---3.	Write a SQL query to retrieve customer_id, customer_name and city from the Customers table
SELECT customer_id,customer_name,city FROM customers
---4.	Write a SQL query to display emp_name, salary, city and Hire_Date of employees working in the IT department
SELECT emp_name,salary,city,Hire_Date FROM Employees WHERE department IN ('IT')
---5.	Write a SQL query to retrieve product_name, category and price for all products in the Electronics category
SELECT product_name,category,price FROM products WHERE category IN ('Electronics')
---6.	Write a SQL query to display order_id, customer_id, order_date and order_amount for orders placed in June 2026
SELECT order_id, customer_id, order_date,order_amount FROM orders WHERE order_date >= '2026-06-01' AND order_date <= '2026-06-30'
---7.	Write a SQL query to retrieve all columns from the Employees table for employees whose department is IT and whose city is either Bangalore or Pune
SELECT * FROM Employees WHERE department IN ('IT') AND city IN ('Bangalore','Pune')
---8.	Write a SQL query to display all columns from the Orders table for orders placed by customer 101 or 102 during June and July 2026
SELECT * FROM orders WHERE customer_id IN ('101','102') AND order_date >= '2026-06-01' AND order_date < '2026-08-01' 
---9.	A company wants to identify employees whose records are incomplete. Write a SQL query to retrieve all columns from Employees for employees whose department, salary, email or dept_id information is missing (NULL)
SELECT * FROM Employees WHERE department IS NULL OR salary IS NULL OR email IS NULL OR dept_id IS NULL
---10.	An e-commerce company wants to review successful UPI transactions. Write a SQL query to retrieve all columns from Payments1 for transactions where payment_mode is UPI and payment_status is Success
SELECT * FROM Payments1 WHERE payment_mode = 'UPI' AND payment_status = 'Success'