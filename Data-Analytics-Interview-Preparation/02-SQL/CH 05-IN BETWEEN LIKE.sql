-----------------------------------------------------IN	BETWEEN	LIKE----------------------------------------------------------------------------
---1.	Write a SQL query to retrieve all employees who belong to either the 'IT', 'HR' or 'Finance' department
SELECT * FROM Employees WHERE department IN ('IT','HR','Finance')
---2.	Write a SQL query to retrieve all employees whose salary is between 60000 and 120000, including both boundary values
SELECT * FROM Employees WHERE salary BETWEEN 60000 AND 120000 ORDER BY salary
---3.	Write a SQL query to retrieve all employees whose names start with the letter 'A'
SELECT * FROM Employees WHERE emp_name LIKE 'A%'
---4.	Write a SQL query to retrieve all customers whose cities are either 'Bangalore', 'Mumbai', 'Delhi' or 'Pune'
SELECT * FROM Customers WHERE city IN ('Bangalore', 'Mumbai', 'Delhi','Pune')
---5.	Write a SQL query to retrieve all orders placed between '2026-06-01' and '2026-06-30', including both dates
SELECT * FROM orders WHERE order_date BETWEEN '2026-06-01' and '2026-06-30'
---6.	Write a SQL query to retrieve all employees whose email addresses end with 'gmail.com'
SELECT * FROM Employees WHERE email LIKE '%gmail.com'
---7.	Write a SQL query to retrieve employees who belong to either the 'IT' or 'Finance' department and whose salaries are between 80000 and 150000
SELECT * FROM Employees WHERE department IN ('IT','Finance') AND salary BETWEEN 80000 AND 150000 
---8.	An HR team wants to identify employees whose names contain the substring 'sha', regardless of whether it appears at the beginning, middle or end of the name. Write a SQL query to retrieve their employee ID, employee name and department.
SELECT emp_id, emp_name,department FROM Employees WHERE emp_name LIKE '%sha%'
---9.   An e-commerce company wants to identify orders placed during June 2026 with order amounts between 1000 and 3000, where the customer ID belongs to either 102, 103, 104 or 106. Write a SQL query to retrieve order ID, customer ID, order date and order amount.
SELECT order_id,customer_id,order_date,order_amount FROM orders WHERE order_date >= '2026-06-01' AND order_date <= '2026-06-30' AND order_amount BETWEEN 1000 AND 3000 AND customer_id IN ('102','103','104','106')
---10.	A finance team wants to identify payment transactions made through either 'UPI' or 'Credit Card', where the payment status starts with the letter 'S'. Write a SQL query to retrieve payment ID, order ID, payment mode and payment status.
SELECT payment_id, order_id, payment_mode,payment_status FROM Payments1 WHERE payment_mode IN ('UPI','Credit Card') AND payment_status LIKE 'S%'