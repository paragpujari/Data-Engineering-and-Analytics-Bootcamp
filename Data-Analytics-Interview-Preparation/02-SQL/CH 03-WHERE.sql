----------------------------------------------------------WHERE----------------------------------------------------------------------------------------
---1.	Write a SQL query to retrieve all employee records from the Employees table where the department is 'IT'
SELECT * FROM Employees WHERE department IN ('IT')
---2.	Write a SQL query to display employees whose salary is greater than 100000
SELECT * FROM Employees WHERE salary > 100000
---3.	Write a SQL query to retrieve all customer records where the city is 'Bangalore'
SELECT * FROM Customers WHERE city IN ('Bangalore')
---4.	Write a SQL query to retrieve all products whose price is less than 10000
SELECT * FROM products WHERE price < 10000
---5.	Write a SQL query to retrieve employees whose salary is between 50000 and 100000
SELECT * FROM Employees WHERE salary BETWEEN 50000 AND 100000 ORDER BY salary
---6.	Write a SQL query to retrieve all orders where the order amount is greater than or equal to 2000 and less than or equal to 5000
SELECT * FROM orders WHERE order_amount >= 2000 AND order_amount <= 5000
---7.	Write a SQL query to retrieve employees whose employment status is either 'Active' or 'Inactive' and whose department is 'IT'
SELECT * FROM Employees WHERE (status = 'Active' OR status = 'Inactive') AND department IN ('IT')
---8.	An HR team wants to identify employees who are currently active and earn a salary greater than 100000. Write a SQL query to retrieve their employee ID, employee name, salary and status
SELECT emp_id, emp_name,salary,status FROM Employees WHERE status = 'Active' AND salary > 100000
---9.	An e-commerce company wants to investigate unsuccessful transactions. Write a SQL query to retrieve all payment records where the payment status is 'Failed'
SELECT * FROM Payments1 WHERE payment_status = 'Failed'
---10.	A sales team wants to review orders placed during June 2026 with an order amount greater than 1000. Write a SQL query to retrieve the order ID, customer ID, order date and order amount
SELECT order_id,customer_id, order_date,order_amount FROM orders WHERE (order_date >= '2026-06-01' AND order_date <= '2026-06-30') AND order_amount > 1000 