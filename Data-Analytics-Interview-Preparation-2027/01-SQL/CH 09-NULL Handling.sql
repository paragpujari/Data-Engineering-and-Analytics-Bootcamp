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

--------------------------------------------Company Oriented Preparation--------------------------------------------------------------------------
---11. Write a SQL query to retrieve all employees whose email address is NULL. Display only their employee ID, employee name, and email
SELECT emp_id,emp_name,email FROM Employees WHERE email IS NULL
---12. Write a SQL query to retrieve all employees whose salary is NULL and replace the missing salary with 50000 using ISNULL()
SELECT *,ISNULL(salary,50000) as new_salary FROM Employees WHERE salary IS NULL
---13. Write a SQL query to retrieve all employees whose department and department ID are both NULL
SELECT * FROM Employees WHERE department IS NULL AND dept_id IS NULL
---14. 
/*
	Write a SQL query to display all employees. Replace NULL values as follows:
- Department → 'Department Not Assigned'
- Salary → 0
- Email → 'Email Not Available'
Use COALESCE()
*/
SELECT *,COALESCE(department,'Department Not Assigned') as new_department, COALESCE(salary,0) as new_salary,COALESCE(email,'Email Not Available') as new_email FROM Employees
---15. Write a SQL query to retrieve employees who have at least one missing value among department, salary, email, and dept_id
SELECT * FROM Employees WHERE department IS NULL OR salary IS NULL OR email IS NULL OR dept_id IS NULL
---16. Write a SQL query to display all payment records from Payments1. Replace NULL values in payment_mode with 'Mode Not Selected' and payment_status with 'Status Not Available' using ISNULL()
SELECT *,ISNULL(payment_mode,'Mode Not Selected') AS new_payment_mode,ISNULL(payment_status,'Status Not Selected') as new_payment_status FROM Payments1
---17. 
/*
	The HR team wants to identify incomplete employee records.

Write a SQL query to retrieve employees where any two or more of the following columns contain NULL values:
- department
- salary
- email
- dept_id
*/
SELECT *
FROM Employees
WHERE
    CASE WHEN department IS NULL THEN 1 ELSE 0 END +
    CASE WHEN salary IS NULL THEN 1 ELSE 0 END +
    CASE WHEN email IS NULL THEN 1 ELSE 0 END +
    CASE WHEN dept_id IS NULL THEN 1 ELSE 0 END >= 2;
---18.
/*
Write a SQL query to generate an employee report using COALESCE() with the following requirements:
- Replace NULL department with 'Unassigned'.
- Replace NULL salary with 0.
- Replace NULL email with 'No Email'.
- Replace NULL dept_id with -1.
Ensure that the report does not display NULL values in these four columns
*/
SELECT COALESCE(department,'Unassigned') as new_department ,
	   COALESCE(salary, 0)				 as new_salary     ,
	   COALESCE(email, 'No Email')		 as new_email      ,
	   COALESCE(dept_id,-1)		    	 as new_deptid
	   FROM Employees
	   ORDER BY 1
---19.
/*
	During an employee data audit, the HR department identifies records containing missing information.

Write a SQL query to retrieve employees who have NULL values in either their salary or department.

Display:
- emp_id
- emp_name
- department
- salary
Replace NULL department with 'Pending Assignment' and NULL salary with 0 using COALESCE()
*/
SELECT emp_id,emp_name,COALESCE(department,'Pending Assignment') AS department,COALESCE(salary,0) AS salary
FROM Employees 
WHERE (salary IS NULL) OR (department IS NULL)
---20.
/*
	The finance department wants to identify payment records containing incomplete payment information.

Using the Payments1 table, write a SQL query to:
- Retrieve records where payment_mode is NULL or payment_status is NULL.
- Replace NULL payment_mode with 'Unknown'.
- Replace NULL payment_status with 'Not Processed'.
- Display payment_id, order_id, payment_mode, and payment_status.
Use IS NULL and ISNULL()
*/
SELECT 
payment_id														,
order_id														,
ISNULL(payment_mode,'Unknown') as payment_mode					,
ISNULL(payment_status,'Not Processed') as payment_status
FROM Payments1 
WHERE payment_mode IS NULL OR payment_status IS NULL