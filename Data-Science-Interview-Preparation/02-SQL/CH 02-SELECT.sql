--------------------------------------------------------SELECT------------------------------------------------------------------
---1. Write a SQL query to retrieve all columns and records from the Employees table
SELECT * FROM Employees
---2. Write a SQL query to display only employee ID, employee name, department, and salary from the Employees table
SELECT emp_id, emp_name,department,salary FROM Employees ORDER BY 1
---3. Write a SQL query to display employee name, city, and email address from the Employees table
SELECT emp_name,city,email FROM Employees ORDER BY 1
---4. Write a SQL query to retrieve department ID and department name from the Departments table
SELECT dept_id,dept_name FROM Departments
---5. Write a SQL query to display employee name and salary, renaming the columns as Employee_Name and Annual_Salary
SELECT emp_name	AS Employee_Name, salary AS Annual_Salary FROM Employees ORDER BY 1
---6. Write a SQL query to display the employee name, department, and salary of employees whose salary is greater than 1,00,000
SELECT emp_name,department,salary FROM Employees WHERE salary > 100000 ORDER BY salary
---7. Write a SQL query to display employees belonging to the IT and Finance departments
SELECT * FROM Employees WHERE department IN ('IT','Finance') ORDER BY salary
---8. Write a SQL query to retrieve employees whose salary is between 60,000 and 1,50,000
SELECT * FROM Employees WHERE salary BETWEEN 60000 AND 150000 ORDER BY salary
---9. Write a SQL query to display employees who are currently Active and belong to the IT department
SELECT * FROM Employees WHERE status = 'Active' AND department = 'IT' ORDER BY salary
---10. Write a SQL query to display employees who are not from Delhi or Mumbai
SELECT * FROM Employees WHERE city NOT IN ('Delhi','Mumbai') ORDER BY salary
---11. Write a SQL query to display all unique department names available in the Employees table
SELECT DISTINCT department AS Unique_department FROM Employees ORDER BY 1
---12. Write a SQL query to retrieve the top 5 highest-paid employees from the Employees table
SELECT TOP 5 * FROM Employees ORDER BY salary DESC
---13. Write a SQL query to display the employee details sorted by department in ascending order and salary in descending order
SELECT * FROM Employees ORDER BY department ASC,salary DESC
---14. Write a SQL query to display employees whose names start with the letter 'A' and whose salary is greater than 1,00,000
SELECT * FROM Employees WHERE emp_name LIKE 'A%' AND salary > 100000 ORDER BY salary
---15. Write a SQL query to display employees who have a NULL department, salary, or email address
SELECT * FROM Employees WHERE department IS NULL OR salary IS NULL OR email IS NULL
---16. Write a SQL query to retrieve employees who belong to IT, have an Active status, and earn a salary greater than 1,20,000
SELECT * FROM Employees WHERE department = 'IT' AND status = 'Active' AND salary > 120000 ORDER BY salary
---17. Write a SQL query to display the top 3 highest-paid employees from Bangalore, excluding employees whose salary is NULL
SELECT TOP 3 * FROM Employees WHERE city = 'Bangalore' AND salary IS NOT NULL ORDER BY salary DESC
---18. Write a SQL query to retrieve employees whose names contain the letter 'a', who belong to either IT or Finance, and whose status is Active
SELECT * FROM Employees WHERE emp_name LIKE '%a%' AND department IN ('IT','Finance') AND status = 'Active' ORDER BY salary ASC
---19. Write a SQL query to display employees hired between 1 January 2023 and 31 December 2023, sorted by Hire_Date in ascending order
SELECT * FROM Employees WHERE Hire_Date BETWEEN '2023-01-01' AND '2023-12-31' ORDER BY Hire_Date
---20. 
/*
	Write a SQL query to retrieve employees who are either:
		- From Pune and belong to the IT department.
		- From Bangalore and belong to the Finance department.
Display employee ID, employee name, department, city, and salary
*/
SELECT * FROM Employees WHERE (city = 'Pune' AND department = 'IT') OR (city = 'Bangalore' AND department = 'Finance') ORDER BY salary