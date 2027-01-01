--------------------------------------------------- ALIASES ---------------------------------------------------

-- 1. Write a SQL query to display employee ID as Employee ID
SELECT emp_id			AS		[Employee ID]  FROM Employees ORDER BY 1

-- 2. Write a SQL query to display employee name as Employee Name
SELECT emp_name			AS		[Employee Name] FROM Employees ORDER BY 1

-- 3. Write a SQL query to display department as Department Name
SELECT department		AS		[Department Name] FROM Employees ORDER BY 1

-- 4. Write a SQL query to display salary as Employee Salary
SELECT salary			AS		[Employee Salary] FROM Employees ORDER BY 1

-- 5. Write a SQL query to display city as City Name
SELECT city				AS		[City]			  FROM Employees  ORDER BY 1

-- 6. Write a SQL query to display Hire_Date as Joining Date
SELECT Hire_Date		AS		[Joining Date] FROM Employees ORDER BY 1

-- 7. Write a SQL query to display birth_date as Date of Birth
SELECT birth_date		AS		[Date of Birth] FROM Employees ORDER BY 1

-- 8. Write a SQL query to display email as Email Address
SELECT email			AS		[Email Address] FROM Employees ORDER BY 1

-- 9. Write a SQL query to display status as Employee Status
SELECT status			AS		[Employee Status] FROM Employees ORDER BY 1

-- 10. Write a SQL query to display dept_id as Department ID
SELECT dept_id			AS		[Department ID] FROM Employees ORDER BY 1

-- 11. Write a SQL query to display employee ID, employee name and salary using meaningful column aliases
SELECT emp_id	AS	[employee ID], emp_name AS [employee name], salary AS [salary] FROM Employees ORDER BY 1

-- 12. Write a SQL query to display employee name and department with aliases Employee Name and Department Name
SELECT emp_name			AS		[employee name], department	AS	[Department] FROM Employees ORDER BY 1

-- 13. Write a SQL query to display employee name, salary, and city using appropriate column aliases
SELECT emp_name		AS		[employee name], salary  AS [Salary], city AS [City] FROM Employees ORDER BY 1

-- 14. Write a SQL query to display all employee details using the Employees table alias E
SELECT * FROM Employees E

-- 15. Write a SQL query to display employee ID, employee name and salary using the table alias E
SELECT E.emp_id		AS		[Employee ID], E.emp_name		AS		[Employee Name], E.salary  AS [Employee Salary] FROM Employees E ORDER BY 1

-- 16. Write a SQL query to display employee name and department using the table alias Emp
SELECT Emp.emp_name		AS		[Employee Name], Emp.department		AS	[Department] FROM Employees Emp ORDER BY 1

-- 17. Write a SQL query to display employee ID, employee name, department, and city using the table alias E
SELECT E.emp_id		AS		[Employee ID], E.emp_name	AS		[Employee name], E.department		AS		[Department], E.city	AS	[City] FROM Employees E ORDER BY 1

-- 18. Write a SQL query to display employee name and salary using column aliases and the table alias E
SELECT E.emp_name		AS		[Employee Name], E.salary	AS		[salary] FROM Employees E ORDER BY 1

-- 19. Write a SQL query to display employee ID as ID,employee name as Name, and salary as Salary using the table alias E
SELECT E.emp_id		AS		[Employee ID] , E.emp_name	AS	[Employee Name], E.salary AS [Salary] FROM Employees E ORDER BY 1

-- 20. Write a SQL query to display all columns with meaningful column aliases using the Employees table alias E
SELECT 
E.emp_id                    AS             [Emp ID]                ,
E.emp_name					AS             [Emp Name]              ,
E.department				AS             [Department]            ,
E.salary					AS             [Salary]                ,
E.city						AS             [City]                  ,
E.Hire_Date					AS             [Joining Date]          ,
E.birth_date				AS             [Birth   Date]          ,
E.email						AS             [Email]                 ,
E.status					AS             [Status]                ,
E.dept_id					AS             [Department ID]         ,
E.phone_number				AS             [Phone Number]                
FROM Employees E
ORDER BY 1