--------------------------------------------------ORDERBY---------------------------------------------------------------------------------
---1.	Write a SQL query to retrieve all employees sorted by their salary in ascending order
SELECT * FROM Employees ORDER BY salary ASC
---2.	Write a SQL query to retrieve all employees sorted by their salary in descending order
SELECT * FROM Employees ORDER BY salary DESC
---3.	Write a SQL query to retrieve all employees sorted alphabetically by their employee names
SELECT * FROM Employees ORDER BY emp_name ASC
---4.	Write a SQL query to retrieve all customers sorted by their city names in ascending alphabetical order
SELECT * FROM customers ORDER BY city ASC
---5.	Write a SQL query to retrieve all products sorted by their prices in descending order
SELECT * FROM products ORDER BY price DESC
---6.	Write a SQL query to retrieve all employees sorted first by department in ascending order and then by salary in descending order within each department
SELECT * FROM Employees ORDER BY department ASC, salary DESC
---7.	Write a SQL query to retrieve all orders sorted by customer ID in ascending order and order amount in descending order within each customer
SELECT * FROM orders ORDER BY customer_id ASC,order_amount DESC
---8.	Write a SQL query to retrieve all employees sorted by employee status in ascending order and hire date in descending order within each status
SELECT * FROM Employees ORDER BY status ASC,Hire_Date DESC
---9.	Write a SQL query to retrieve all products sorted first by category in ascending order and then by price in descending order within each category
SELECT * FROM products ORDER BY category ASC,price DESC
---10.	Write a SQL query to retrieve all payment records sorted by payment status in ascending order and payment mode in descending alphabetical order
SELECT * FROM Payments1 ORDER BY payment_status ASC, payment_mode DESC
---11.	The HR team wants to review employee compensation, starting with the highest-paid employees and ending with the lowest-paid employees. Write a query to retrieve all employee records in the required salary order
SELECT * FROM Employees ORDER BY salary DESC
---12.	The recruitment team wants to review recently hired employees first. Write a query to retrieve all employees sorted by their hire dates, with the most recently hired employees appearing first
SELECT emp_id, emp_name, department,salary , city, Hire_Date,birth_date FROM Employees ORDER BY Hire_Date DESC
---13.	The sales team wants to identify high-value orders for business review. Write a query to retrieve all orders sorted by order amount from highest to lowest, using order date as the secondary sorting criterion in descending order
SELECT order_id, customer_id,order_date, order_amount FROM orders ORDER BY order_amount DESC,order_date DESC
---14.	The customer relationship team wants to organize customer records alphabetically by customer name. Write a query to retrieve all customers sorted by customer name in ascending order
SELECT * FROM customers ORDER BY customer_name ASC
---15.	The finance team wants to review payment transactions by status, prioritizing Failed payments alphabetically within the status groups and arranging payment records by payment ID in descending order within each payment mode. Write a query to retrieve all payment records using the specified sorting requirements
SELECT * FROM Payments1 ORDER BY payment_status ASC,payment_mode ASC,payment_id DESC