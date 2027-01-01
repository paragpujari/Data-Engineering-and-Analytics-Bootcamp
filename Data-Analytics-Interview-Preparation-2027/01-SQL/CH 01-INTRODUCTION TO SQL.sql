----------------------------------------------------INTRODUCTION TO SQL-------------------------------------------------------------------------
--1. Write a SQL query to display all records from the Employees table
SELECT * FROM Employees
--2. Write a SQL query to display all columns from the Employees table
SELECT emp_id,emp_name,department,salary,city,Hire_Date,birth_date,email,status,dept_id,phone_number FROM Employees
--3. Write a SQL query to display only employee names from the Employees table
SELECT emp_name FROM Employees
--4. Write a SQL query to display employee IDs from the Employees table
SELECT emp_id FROM Employees ORDER BY 1
--5. Write a SQL query to display employee names and their departments
SELECT emp_name AS [Employee Name], department AS [Department] FROM Employees
--6. Write a SQL query to display employee names and their salaries
SELECT emp_name	AS	[Employee Name], salary    AS [Salary] FROM Employees ORDER BY 1
--7. Write a SQL query to display employee names, departments, and cities
SELECT emp_name,department,city  FROM Employees ORDER BY 1
--8. Write a SQL query to display employee IDs, employee names, and email addresses
SELECT emp_id, emp_name,email FROM Employees ORDER BY 1
--9. Write a SQL query to display employee names, joining dates, and birth dates
SELECT emp_name, Hire_Date AS [Joining Date], birth_date AS [birth dates] FROM Employees ORDER BY 1
--10. Write a SQL query to display department IDs and department names
SELECT dept_id AS [Department ID], department AS [Department Names] FROM Employees ORDER BY 1
--11. Write a SQL query to retrieve employee details from the Employees table
SELECT * FROM Employees
--12. Write a SQL query to retrieve employee names and phone numbers
SELECT emp_name, phone_number FROM Employees ORDER BY 1
--13. Write a SQL query to retrieve employee IDs, names, and employment status
SELECT emp_id	AS	[Employee ID], emp_name	AS	[Employee Name], status AS [Employment Status] FROM Employees ORDER BY 1
--14. Write a SQL query to retrieve employee names and their department IDs
SELECT E.emp_name	AS [Employee Name], E.dept_id AS [Department ID] FROM Employees E ORDER BY 1
--15. Write a SQL query to retrieve salary and city details of all employees
SELECT salary,city FROM Employees
--16. Write a SQL query to display all columns from the Employees table using SELECT
SELECT * FROM Employees
--17. Write a SQL query to display employee names, emails, and phone numbers
SELECT emp_name AS [Employee names], email AS [Email], phone_number AS [Phone number] FROM Employees ORDER BY 1
--18. Write a SQL query to display employee IDs, names, departments, and salaries
SELECT emp_id AS [Employee ID], emp_name AS [Employee Name], department AS [Department], salary AS [Salary] FROM Employees ORDER BY 1
--19. Write a SQL query to retrieve all employee information, including personal and job-related details
SELECT * FROM Employees
--20. Write a SQL query to display employee names, departments, salaries, cities, and employment status
SELECT emp_name,department,salary,city,status FROM Employees ORDER BY 1
---21. Write a SQL query to display employee names and their departments
SELECT emp_name,department FROM Employees
---22. Write a SQL query to display employee IDs, salaries, and cities
SELECT emp_id,salary,city FROM Employees ORDER BY 1
---23. Write a SQL query to display employee names, email addresses, and employment status
SELECT emp_name,email,status FROM Employees
---24. Write a SQL query to display employee IDs, joining dates, and department IDs
SELECT emp_id,Hire_Date AS [Joining Date],dept_id AS [Department ID] FROM Employees ORDER BY 1
---25. Write a SQL query to display employee names, salaries, birth dates, and phone numbers
SELECT emp_name,salary,birth_date,phone_number FROM Employees ORDER BY 1

