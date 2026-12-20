--------------------------------------------------AND OR NOT--------------------------------------------------------------------------------------
---1.	Write a SQL query to retrieve employees who belong to the 'IT' department AND have a salary greater than 100000
SELECT * FROM Employees WHERE department IN ('IT') AND salary > 100000
---2.	Write a SQL query to retrieve employees who belong to either the 'HR' department OR the 'Finance' department
SELECT * FROM Employees WHERE department = 'HR' OR department = 'Finance'
---3.	Write a SQL query to retrieve all employees who do NOT belong to the 'IT' department
SELECT * FROM Employees WHERE department NOT IN ('IT') 
---4.	Write a SQL query to retrieve employees who belong to the 'IT' department AND have a salary greater than 120000 OR belong to the 'Finance' department
SELECT * FROM Employees WHERE department = 'IT' AND salary > 120000 OR department = 'Finance'
---5.	Write a SQL query to retrieve all employees who are 'Active' AND do NOT belong to the 'HR' department
SELECT * FROM Employees WHERE status IN ('Active') AND department <> 'HR'
---6.	Write a SQL query to retrieve all customers whose city is either 'Bangalore' OR 'Mumbai', excluding customers whose city is 'Mumbai'
SELECT * FROM customers WHERE(city IN ('Bangalore') OR city IN ('Mumbai')) AND city NOT IN ('Mumbai')
---7.	Write a SQL query to retrieve employees who are 'Active', belong to either the 'IT' or 'Finance' department, and do NOT have a salary less than 100000
SELECT * FROM Employees WHERE status = 'Active' AND (department IN ('IT') OR department IN ('Finance')) AND NOT salary < 100000 
---8.	An HR team wants to identify employees who belong to the 'IT' department and earn more than 120000, OR employees who belong to the 'Finance' department and earn more than 80000. Write a SQL query to retrieve employee ID, employee name, department and salary.
SELECT emp_id, emp_name,department,salary FROM Employees WHERE (department = 'IT' AND salary > 120000) OR (department = 'Finance' AND salary > 80000) 
---9.	An e-commerce company wants to identify successful transactions made through either 'UPI' or 'Credit Card'. Exclude transactions with payment status 'Pending'. Write a SQL query to retrieve payment ID, order ID, payment mode and payment status.
SELECT payment_id,order_id,payment_mode,payment_status FROM Payments1 WHERE (payment_status = 'Success' AND (payment_mode = 'UPI' OR payment_mode = 'Credit Card')) AND payment_status <> 'Pending'
---10.	A sales manager wants to identify orders placed in June or July 2026, where the order amount is greater than 1000 and the customer ID is NOT 101. Write a SQL query to retrieve order ID, customer ID, order date and order amount.
SELECT order_id,customer_id,order_date,order_amount FROM orders WHERE (YEAR(order_date) = '2026' AND (MONTH(order_date) = '06' OR MONTH(order_date) = '07')) AND order_amount > 1000 AND customer_id <> '101' 
