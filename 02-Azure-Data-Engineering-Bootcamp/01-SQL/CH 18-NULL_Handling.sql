--------------------------------------------------NULL Handling----------------------------------------------------------------------------------------
---1.	Write an SQL query to retrieve all employees whose department value is NULL
SELECT * FROM Employees WHERE department IS NULL
---2.	Write an SQL query to display employees whose salary is NULL
SELECT * FROM Employees WHERE salary IS NULL
---3.	Write an SQL query to retrieve employees whose email or dept_id is NULL
SELECT * FROM Employees WHERE (email IS NULL) OR (dept_id IS NULL)
---4.	Write an SQL query to retrieve all employees who have values in both department and salary columns
SELECT * FROM Employees WHERE (department IS NOT NULL) AND (salary IS NOT NULL) ORDER BY salary
---5.	Write an SQL query to display employees whose department, salary, and email columns are all NULL
SELECT * FROM Employees WHERE (department IS NULL) AND (salary IS NULL) AND (email IS  NULL) ORDER BY salary
---6.	Write an SQL query to retrieve employees who have a NULL value in at least one of the following columns: department, salary, email, or dept_id
SELECT * FROM Employees WHERE (department IS NULL) OR (email IS NULL) OR (salary IS NULL) OR (dept_id IS NULL) ORDER BY salary
---7.	Write an SQL query to identify customers who do not have any matching orders, considering the Customers and Orders tables
SELECT * FROM
customers c
LEFT JOIN orders o
ON   c.customer_id = o.customer_id
WHERE o.customer_id IS NULL
ORDER BY 1
---8.	The HR department wants to identify incomplete employee records. Write a query to retrieve employees with missing values in any of these columns: emp_name, department, salary, city, or email
SELECT * FROM Employees WHERE (emp_name IS NULL) OR (department IS NULL) OR (salary IS NULL) OR (city IS NULL) OR (email IS NULL) ORDER BY salary
---9.	Write an SQL query to retrieve orders where order_amount is NULL and identify records that require payment amount verification
SELECT * FROM orders WHERE order_amount IS NULL 

SELECT *
FROM orders o
LEFT JOIN Payments1 p
ON   o.order_id = p.order_id
WHERE o.order_amount IS NULL

---10.	Write an SQL query to retrieve employees whose dept_id does not contain a NULL value but does not match any department in the Departments table
SELECT *
FROM Employees e
WHERE e.dept_id IS NOT NULL AND e.dept_id NOT IN (
SELECT d.dept_id FROM Departments d
)

 