----------------------------------------------------COALESCE AND ISNULL------------------------------------------------------------------------------
---1.	Write an SQL query to retrieve all employees whose email value is NULL
SELECT * FROM Employees WHERE email IS NULL
---2.	Write an SQL query to display employees whose salary is NULL
SELECT * FROM Employees WHERE salary IS NULL
---3.	Write an SQL query to retrieve employees whose email or dept_id is NULL
SELECT * FROM Employees WHERE (email IS NULL) OR (dept_id IS NULL)
---4.	The HR team wants to identify incomplete employee records. Write an SQL query to retrieve employees with missing values in any of these columns: emp_name, department, salary, city, or email
SELECT * FROM Employees WHERE emp_name IS NULL OR department IS NULL OR salary IS NULL OR city IS NULL OR email IS NULL
---5.	The sales team wants to identify customers who have not placed any orders. Write an SQL query to retrieve customers without matching records in the Orders table
SELECT *
FROM customers c
LEFT JOIN Orders o
ON   c.customer_id = o.customer_id
WHERE o.customer_id IS NULL
ORDER BY 1
---6.	Write an SQL query to display all employee names and replace NULL values in the department column with 'Not Assigned' using ISNULL()
SELECT emp_name, department,ISNULL(department,'Not Assigned') as new_department FROM Employees
---7.	Write an SQL query to display employee names and salaries, replacing NULL salary values with 0 using COALESCE()
SELECT emp_name,salary,COALESCE(salary,0) as new_salary FROM Employees
---8.	Write an SQL query to display employee names and email addresses, replacing NULL emails with 'Email Not Available' using ISNULL()
SELECT emp_name,email,ISNULL(email,'Email Not Available') as new_email FROM Employees
---9.	Write an SQL query to display employee names and their department IDs. If dept_id is NULL, display -1 using COALESCE()
SELECT emp_name,dept_id,COALESCE(dept_id,-1) as new_dept_id FROM Employees
---10.	Write an SQL query to display employee names and determine their department name using COALESCE() between the employee's department column and a fallback value 'Unassigned'
SELECT emp_name,department,COALESCE(department,'Unassigned') as new_department FROM Employees
---11.	Write an SQL query to display employee names and select the first available value from department, city, and 'Unknown' using COALESCE()
SELECT emp_name,department,COALESCE(department,'Unkown') as new_department,city,COALESCE(city,'Unknown') as new_city FROM Employees
---12.	Write an SQL query to display order amounts and replace NULL values with 0 using ISNULL(). Also display the customer ID
SELECT customer_id,order_amount,ISNULL(order_amount,0) as new_order_amount FROM orders
---13.  The HR team wants to generate a complete employee report. Write an SQL query to display emp_name, department, salary, and email, replacing all NULL values with suitable default values using COALESCE()
SELECT 
emp_name													,
COALESCE(emp_name,'Unknown') as new_emp_name				,
department													,
COALESCE(department,'Unknown') as new_department			,
email														,
COALESCE(email,'Unknown') as new_email
FROM Employees
---14.	The sales team wants a customer order report. Write an SQL query to display every customer along with their order amount. If a customer has no matching order or the order amount is NULL, display 0 as the order amount using COALESCE()
SELECT c.customer_id,SUM(o.order_amount) AS Total_order_amount, COALESCE(SUM(o.order_amount),0) AS new_order_amount
FROM customers c
LEFT JOIN orders o
ON   c.customer_id = o.customer_id
GROUP BY c.customer_id
ORDER BY 2 DESC
---15.	The finance team wants to generate a payment report. Write an SQL query to display payment_id, order_id, payment_mode, and payment_status, replacing any NULL payment mode with 'Not Specified' and NULL payment status with 'Pending' using ISNULL() or COALESCE()
SELECT payment_id,order_id,payment_mode,ISNULL(payment_mode,'Not Specified') as new_payment_mode,payment_status,COALESCE(payment_status,'Pending') as new_payment_status
FROM Payments1