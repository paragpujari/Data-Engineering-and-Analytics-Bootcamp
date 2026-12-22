--------------------------------------------------AND OR NOT----------------------------------------------------------------------------------
---1.	Write a SQL query to retrieve employees who belong to the IT department AND have a salary greater than ₹100,000
SELECT * FROM Employees WHERE department = 'IT' AND salary > 100000
---2.	Write a SQL query to retrieve customers who belong to either Bangalore OR Mumbai
SELECT * FROM customers WHERE city = 'Bangalore' OR city = 'Mumbai'
---3.	Write a SQL query to retrieve all employees who are NOT from the IT department
SELECT * FROM Employees WHERE NOT department = 'IT'
---4.	Write a SQL query to retrieve employees who belong to the IT department AND have a salary greater than ₹100,000 AND are Active
SELECT * FROM Employees WHERE department = 'IT' AND salary > 100000 AND status = 'Active'
---5.	Write a SQL query to retrieve customers who belong to either Delhi OR Bangalore AND whose customer ID is greater than 100
SELECT * FROM customers WHERE (city = 'Delhi' OR city = 'Bangalore') AND customer_id > 100 
---6.	Write a SQL query to retrieve orders where the order amount is greater than ₹2,000 AND the customer ID is either 101 OR 102
SELECT * FROM orders WHERE order_amount > 2000 AND (customer_id = '101' OR customer_id = '102') 
---7.	Write a SQL query to retrieve employees who belong to either IT OR Finance but are NOT Inactive
SELECT * FROM Employees WHERE (department = 'IT' OR department = 'Finance') AND NOT status = 'Inactive' 
---8.	Write a SQL query to retrieve products that belong to the Electronics category AND are NOT priced below ₹5,000
SELECT * FROM products WHERE category = 'Electronics' AND NOT price < 5000 ORDER BY price
---9.	A company wants to identify successful UPI transactions and successful Credit Card transactions. Write a SQL query to retrieve payment records where the payment status is Success AND the payment mode is either UPI OR Credit Card
SELECT * FROM Payments1 WHERE payment_status = 'Success' AND (payment_mode = 'UPI' OR payment_mode = 'Credit Card')
---10.	A company wants to identify employees eligible for a special salary review. Retrieve employees who belong to IT OR Finance, have a salary greater than ₹80,000, and are NOT Inactive
SELECT * FROM Employees WHERE (department = 'IT' OR department = 'Finance') AND salary > 80000 AND NOT status = 'Inactive'