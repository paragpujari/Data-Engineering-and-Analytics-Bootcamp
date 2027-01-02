--------------------------------------------------DISTINCT---------------------------------------------------------------------------------------
---1. Write a SQL query to display all unique department names from the Employees table
SELECT DISTINCT department AS Unique_department FROM Employees ORDER BY 1
---2. Write a SQL query to display all unique cities from the Employees table
SELECT DISTINCT city AS Unique_city FROM Employees ORDER BY 1
---3. Write a SQL query to display all unique employee statuses from the Employees table
SELECT DISTINCT status AS Unique_employee_status FROM Employees ORDER BY 1
---4. Write a SQL query to display all unique department IDs from the Employees table
SELECT DISTINCT dept_id AS Unique_department_id FROM Employees ORDER BY 1
---5. Write a SQL query to display all unique salaries from the Employees table
SELECT DISTINCT salary AS Unique_salary FROM Employees ORDER BY 1
---6. Write a SQL query to find the unique combinations of department and city from the Employees table
SELECT DISTINCT department, city FROM Employees
---7. Write a SQL query to display unique combinations of department and status
SELECT DISTINCT department,status FROM Employees
---8. Write a SQL query to display unique combinations of city and status
SELECT DISTINCT city, status FROM Employees ORDER BY 1
---9. Write a SQL query to display unique combinations of department, city, and salary
SELECT DISTINCT department,city,salary FROM Employees ORDER BY 1
---10. Write a SQL query to find unique combinations of employee department and department ID
SELECT DISTINCT department,dept_id FROM Employees
---11. Write a SQL query to display the unique departments of employees who belong to Bangalore
SELECT DISTINCT department AS Unique_department FROM Employees WHERE city IN ('Bangalore')
---12. Write a SQL query to display unique cities where employees have Active status
SELECT DISTINCT city AS Unique_cities FROM Employees WHERE status IN ('Active') ORDER BY 1
---13. Write a SQL query to display unique departments of employees whose salary is greater than 1,00,000
SELECT DISTINCT department AS Unique_department FROM Employees WHERE salary > 100000 ORDER BY 1
---14. Write a SQL query to display unique employee statuses for employees belonging to the IT department
SELECT DISTINCT status AS Unique_employee_status FROM Employees WHERE department IN ('IT') ORDER BY 1
---15. Write a SQL query to display unique cities of employees whose salary is between 60,000 and 1,50,000
SELECT DISTINCT city AS Unique_cities FROM Employees WHERE salary BETWEEN 60000 AND 150000 ORDER BY 1
---16. Write a SQL query to retrieve distinct department names of employees who are Active and belong to either Delhi or Bangalore
SELECT DISTINCT department AS Unique_departments FROM Employees WHERE status = 'Active' AND city IN ('Delhi','Bangalore')
---17. Write a SQL query to find distinct cities where employees earn more than 1,00,000
SELECT DISTINCT city AS Unique_city FROM Employees WHERE salary > 100000 ORDER BY 1
---18. Write a SQL query to retrieve distinct combinations of department, city, and status for employees whose names start with the letter 'A'.
SELECT DISTINCT department,city,status FROM Employees WHERE emp_name LIKE 'A%'
---19. Write a SQL query to display distinct department IDs for employees hired during 2023
SELECT DISTINCT dept_id AS Unique_department_id FROM Employees WHERE YEAR(Hire_Date) = 2023
---20. 
/*
	Write a SQL query to retrieve distinct combinations of city and department for employees who are either:
- From Pune with salary greater than 1,00,000.
- From Bangalore with Active status
*/
SELECT DISTINCT city,department FROM Employees WHERE (city IN ('Pune') AND salary > 100000) OR (city IN ('Bangalore') AND status = 'Active') ORDER BY 1