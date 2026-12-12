---------------------------------------------------------SQL Fundamentals----------------------------------------------------------------------------------
---1.	Display all columns and records from the Employees table
SELECT * FROM Employees
---2.	Retrieve the employee name, department, and salary of employees whose salary is greater than 100000
SELECT emp_name,department,salary FROM Employees WHERE salary > 100000 
---3.	Display the distinct cities from the Employees table, sorted alphabetically
SELECT DISTINCT city AS Unique_city FROM Employees ORDER BY 1
---4.	Retrieve employee names and salaries of employees whose salary is between 50000 and 150000, ordered by salary in descending order
SELECT emp_name,salary FROM Employees WHERE salary BETWEEN 50000 AND 150000 ORDER BY salary DESC
---5.	Display employees whose department is either IT or Finance and whose employment status is Active
SELECT * FROM Employees WHERE department IN ('IT','Finance') AND status = 'Active' ORDER BY salary
---6.	Retrieve employees whose names start with the letter 'A' and whose email addresses are not NULL
SELECT * FROM Employees WHERE emp_name LIKE 'A%' AND email IS NOT NULL
---7.	Display the top 5 highest-paid employees, showing employee name, salary, and city
SELECT TOP 5 emp_name,salary,city FROM Employees ORDER BY salary DESC
---8.	The HR team wants to identify employees who have not been assigned a department. Retrieve their employee ID, employee name, department, and department ID
SELECT emp_id, emp_name,department,dept_id FROM Employees WHERE department IS NULL
---9.	The sales team wants to identify potentially incorrect order records. Retrieve all orders where the order amount is zero or negative
SELECT * FROM orders WHERE order_amount <= 0
---10.	The finance team wants to identify payment transactions that require attention. Retrieve all payment records where the payment status is either 'Pending' or 'Failed', displaying payment ID, order ID, payment mode, and payment status
SELECT payment_id,order_id,payment_mode,payment_status FROM Payments1 WHERE payment_status IN ('Failed','Pending')