----------------------------------------------------WHERE-----------------------------------------------------------------------------------
---1.	Write a SQL query to retrieve all employees who belong to the IT department
SELECT * FROM Employees WHERE department IN ('IT')
---2.	Write a SQL query to display employees whose salary is greater than ₹80,000
SELECT * FROM Employees WHERE salary > 80000 
---3.	Write a SQL query to retrieve all customers who belong to the city of Bangalore
SELECT * FROM customers WHERE city IN ('Bangalore')
---4.	Write a SQL query to retrieve employees who belong to the IT department and have a salary greater than ₹1,20,000
SELECT * FROM Employees WHERE department IN ('IT') AND salary > 120000 
---5.	Write a SQL query to display employees who are Active and belong to either the IT or Finance department
SELECT * FROM Employees WHERE status IN ('Active') AND department IN ('IT','Finance') 
---6.	Write a SQL query to retrieve orders placed between 1 June 2026 and 30 June 2026, with an order amount greater than ₹1,000
SELECT * FROM orders WHERE order_date >= '2026-06-01' AND order_date <= '2026-06-30' AND order_amount > 1000 
---7.	Write a SQL query to retrieve employees whose salary is between ₹60,000 and ₹1,30,000, excluding employees from the HR department
SELECT * FROM Employees WHERE salary BETWEEN 60000 AND 130000 AND department <> ('HR') 
---8.	Write a SQL query to retrieve employees whose department is NULL or whose salary is NULL
SELECT * FROM Employees WHERE department IS NULL OR salary IS NULL
---9.	A company wants to identify potentially high-value orders for business analysis. Write a SQL query to retrieve orders where the order amount is greater than ₹2,000, excluding orders with a negative or zero amount
SELECT * FROM orders WHERE order_amount > 2000 AND NOT(order_amount <= 0) 
---10.	A finance team wants to identify successful UPI transactions for reconciliation. Write a SQL query to retrieve payment records where the payment mode is UPI and the payment status is Success
SELECT * FROM Payments1 WHERE payment_mode = 'UPI' AND payment_status = 'Success'

--------------------------------------------Company Oriented Preparation--------------------------------------------------------------------------
---1.	Write a SQL query to retrieve all employees whose department is 'IT'
SELECT * FROM Employees WHERE department = 'IT' ORDER BY salary
---2.	Write a SQL query to retrieve employees whose salary is greater than 100000
SELECT * FROM Employees WHERE salary > 100000 ORDER BY salary
---3.	Write a SQL query to retrieve all customers who belong to either Delhi or Mumbai
SELECT * FROM customers WHERE city = 'Delhi' OR city = 'Mumbai' ORDER BY 1
---4.	Write a SQL query to retrieve employees who belong to the IT department and have a salary greater than 120000
SELECT * FROM Employees WHERE (department = 'IT') AND (salary > 120000) ORDER BY salary
---5.	Write a SQL query to retrieve employees whose salary is between 50000 and 100000
SELECT * FROM Employees WHERE salary BETWEEN 50000 AND 100000 ORDER BY salary
---6.	Write a SQL query to retrieve all employees whose names start with the letter 'A' or 'S'
SELECT * FROM Employees WHERE (emp_name LIKE 'A%') OR (emp_name LIKE 'S%') ORDER BY emp_name
---7.	Write a SQL query to retrieve all employees whose department is not 'IT' and whose salary is not NULL
SELECT * FROM Employees WHERE (department <> 'IT') AND (salary IS NOT NULL) ORDER BY salary
---8.	Write a SQL query to retrieve all orders where the order amount is negative or greater than 4000
SELECT * FROM orders WHERE (order_amount < 0) OR (order_amount > 4000) ORDER BY order_amount
---9.	An e-commerce company wants to identify customers' orders placed in June 2026 where the order amount is greater than 1000 and less than 3000. Write a SQL query using the Orders table.
SELECT * FROM orders WHERE (order_date >= '2026-06-01' AND order_date <= '2026-06-30') AND (order_amount > 1000 AND order_amount < 3000) ORDER BY order_date,order_amount
---10.	A payment company wants to identify all payment records where the payment status is either 'Pending' or 'Failed', and the payment mode is either 'UPI' or 'Credit Card'. Write a SQL query using the Payments1 table
SELECT * FROM Payments1 WHERE (payment_status = 'Pending' OR payment_status = 'Failed') AND (payment_mode  = 'UPI' OR payment_mode = 'Credit Card')