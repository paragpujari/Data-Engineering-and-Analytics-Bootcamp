-----------------------------------------------------NULL Handling----------------------------------------------------------------------------
---1.	Write an SQL query to retrieve all employees whose department value is NULL from the Employees table
SELECT * FROM Employees WHERE department IS NULL
---2.	Write an SQL query to retrieve all employees whose email value is NULL
SELECT * FROM Employees WHERE email IS NULL
---3.	Write an SQL query to display all employees whose salary is NOT NULL
SELECT * FROM Employees WHERE salary IS NOT NULL ORDER BY salary
---4.	Write an SQL query to display employee names and salaries. If the salary is NULL, display 0 instead
SELECT emp_name,CASE WHEN salary IS NULL THEN 0 ELSE salary  END AS new_salary FROM Employees ORDER BY 1
---5.	Write an SQL query to display employee names and departments. If the department is NULL, display 'Not Assigned'
SELECT emp_name,CASE WHEN department IS NULL THEN 'Not Assigned' ELSE department END AS new_department FROM Employees
---6.	Write an SQL query to retrieve employees whose department, salary, and email values are all NOT NULL
SELECT * FROM Employees WHERE department IS NOT NULL AND salary IS NOT NULL and email IS NOT NULL ORDER BY salary
---7.	Write an SQL query to retrieve employees who have at least one NULL value among department, salary, email, and dept_id
SELECT * FROM Employees WHERE (department IS NULL) OR (salary IS NULL) OR (email IS NULL) OR (dept_id IS NULL) ORDER BY salary
---8.	
/*
The HR team wants to generate an employee report. Write an SQL query to display:
- Employee name
- Department
- Salary
- Email
Replace NULL department with 'Unassigned', NULL salary with 0, and NULL email with 'Email Not Available'.
*/
SELECT emp_name,CASE WHEN department IS NULL THEN 'Unassigned' ELSE department     END AS new_department,
				CASE WHEN salary     IS NULL THEN 0            ELSE salary         END AS new_salary    ,
				CASE WHEN email      IS NULL THEN 'Email Not Available' ELSE email END AS new_email 
				FROM Employees
				ORDER BY 3
---9.	The finance team wants to identify orders with missing payment information. Write an SQL query to find orders that do not have a matching record in the Payments1 table
SELECT *
FROM orders o
LEFT JOIN Payments1 p
ON   o.order_id = p.order_id
WHERE p.order_id IS NULL
---10.	
/*
The HR team wants to identify employees with incomplete records. Write an SQL query to retrieve employees where at least one of the following columns is NULL:
- emp_name
- department
- salary
- city
- Hire_Date
- email
- status
- dept_id
*/

SELECT * FROM Employees WHERE (emp_name IS NULL) OR (department IS NULL) OR (salary IS NULL) OR (city IS NULL) or (Hire_Date is null) or (email IS NULL) or (status IS NULL) OR (dept_id IS NULL)

---11.	Write an SQL query to find customers whose customer_name or city is NULL in the Customers table
SELECT * FROM customers WHERE (customer_name IS NULL) OR (city IS NULL)

---12.	Write an SQL query to retrieve employees whose salary, email, and dept_id are all NOT NULL
SELECT * FROM Employees WHERE (salary IS NOT NULL) AND (email IS NOT NULL) AND (dept_id IS NOT NULL) ORDER BY salary

---13.	
/*
Write an SQL query to display emp_name, department, salary, and email. Use the following replacements:
- NULL department → 'Not Assigned'
- NULL salary → 0
- NULL email → 'No Email'
*/
SELECT 
emp_name												, 
COALESCE(department,'Not Assigned') as new_department	,
COALESCE(salary,0) as new_salary						,
COALESCE(email,'No Email')  as new_email
FROM Employees
---14.	Write an SQL query to display emp_name and salary from Employees. If salary is NULL, replace it with 50000 using ISNULL()
SELECT emp_name,ISNULL(salary,50000) AS new_salary FROM Employees  ORDER BY 2 
---15.	Write an SQL query to display order_id, customer_id, and order_amount from Orders. Use NULLIF() to convert order_amount values equal to 0 into NULL
SELECT order_id,customer_id,NULLIF(order_amount,0) as new_order_amount FROM orders ORDER BY 1