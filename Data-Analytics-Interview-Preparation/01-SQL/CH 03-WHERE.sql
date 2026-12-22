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