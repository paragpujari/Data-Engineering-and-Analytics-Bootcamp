----------------------------------------------------------WHERE------------------------------------------------------------------------------------
---1.	Write a SQL query to retrieve all employee records from the Employees table where the department is 'IT'
SELECT * FROM Employees WHERE department IN ('IT')
---2.	Write a SQL query to display employees whose salary is greater than 100000
SELECT * FROM Employees WHERE salary > 100000
---3.	Write a SQL query to retrieve all customer records where the city is 'Bangalore'
SELECT * FROM customers WHERE city IN ('Bangalore')
---4.	Write a SQL query to retrieve employees who belong to the 'IT' department and have a salary greater than 120000
SELECT * FROM Employees WHERE department IN ('IT') AND salary > 120000
---5.	Write a SQL query to retrieve employees who are located in either 'Delhi' or 'Mumbai'
SELECT * FROM Employees WHERE city IN ('Delhi') OR city IN ('Mumbai')
---6.	Write a SQL query to retrieve employees whose salary is between 60000 and 120000 (including both boundary values)
SELECT * FROM Employees WHERE salary BETWEEN 60000 AND 120000 
---7.	Write a SQL query to retrieve all orders where the customer_id is either 101, 102, 103, or 104
SELECT * FROM orders WHERE customer_id IN ('101','102','103','104')
---8.	Your HR team wants to identify all currently active employees. Write a SQL query to retrieve employees whose employment status is 'Active' from the Employees table
SELECT * FROM Employees WHERE status = 'Active'
---9.	Your sales team wants to identify high-value transactions. Write a SQL query to retrieve all orders from the Orders table where the order amount is greater than 2000.
SELECT * FROM orders WHERE order_amount > 2000
---10.	Your finance team wants to identify all unsuccessful or pending payment transactions for further investigation. Write a SQL query to retrieve payment records from the Payments1 table where the payment status is either 'Failed' or 'Pending'.
SELECT * FROM Payments1 WHERE payment_status IN ('Failed','Pending')