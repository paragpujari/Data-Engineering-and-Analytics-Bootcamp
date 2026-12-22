------------------------------------------------NULL HANDLING------------------------------------------------------------------------
---1.	Write a SQL query to retrieve all employees whose department value is NULL AND Handle the NULL department
SELECT *,ISNULL(department,'Unassigned') as new_departments FROM Employees WHERE department IS NULL
---2.	Write a SQL query to display all employees and replace NULL values in the salary column with 0 using ISNULL()
SELECT *,ISNULL(salary,0) as new_salary FROM Employees
---3.	Write a SQL query to display all employees and replace NULL values in the email column with 'Not Provided' using COALESCE()
SELECT *,COALESCE(email,'Not Provided') as new_email FROM Employees
---4.	Write a SQL query to display emp_name, department, and salary. Replace NULL department values with 'Unassigned' and NULL salary values with 0
SELECT emp_name,department,salary,ISNULL(department,'Unassigned') as new_department, ISNULL(salary,0) as new_salary FROM Employees
---5.	Write a SQL query to display all customers and replace NULL values in the city column with 'Unknown City' using COALESCE()
SELECT *,COALESCE(city, 'Unknown City') as new_city FROM customers
---6.	
/*
Write a SQL query to display all employees with the following replacements:
- NULL department → 'Not Assigned'
- NULL salary → 0
- NULL email → 'Email Missing'
- NULL dept_id → -1
*/
SELECT *,ISNULL(department,'Not Assigned') as new_department
		,ISNULL(salary,0)				   as new_salary
		,ISNULL(email,'Email Missing')     as new_email
		,ISNULL(dept_id,-1)                as new_dept_id
		FROM Employees
---7.	Write a SQL query to display every employee's name and salary. If salary is NULL, display 0. Use COALESCE() and ensure that the output contains no NULL salary values
SELECT emp_name,COALESCE(salary,0) as salary FROM Employees
---8.	Write a SQL query to display employee contact information. If email is NULL, display 'Email Not Available'. If both the email and another available fallback value are NULL, display 'No Contact Information'
SELECT *,
CASE WHEN email IS NOT NULL							 THEN email 
	 WHEN email IS NULL AND phone_number IS NOT NULL THEN COALESCE(email,'Email Not Available')
													 ELSE 'No Contact Information'
													 END AS Employee_Contact_Information
FROM Employees
---9.	
/*
The HR department wants to generate an employee report without NULL values.

Write a SQL query to display:
- Employee ID
- Employee Name
- Department (replace NULL with 'Unassigned')
- Salary (replace NULL with 0)
- Email (replace NULL with 'Not Provided')
- Department ID (replace NULL with -1)
Use ISNULL()
*/
SELECT 
emp_id																	,
emp_name																,
ISNULL(department,'Unassigned') AS department							,
ISNULL(salary,0)				AS Salary								,
ISNULL(email,'Not Provided')	AS Email								,
ISNULL(dept_id,-1)			    AS department_id
FROM Employees
---10.	
/*
The finance department wants to generate a payment report without missing payment information.

Using the Payments1 table, write a SQL query to display:
- Payment ID
- Order ID
- Payment Mode (replace NULL with 'Unknown Mode')
- Payment Status (replace NULL with 'Pending')
Use COALESCE()
*/
SELECT payment_id, order_id,COALESCE(payment_mode,'Unknown Mode') AS new_payment_mode, COALESCE(payment_status,'Pending') AS new_payment_status
FROM Payments1