-----------------------------------------------------------WHERE-------------------------------------------------------------------------
---1. Write a SQL query to display all employees whose department is IT
SELECT * FROM Employees WHERE department = 'IT' ORDER BY salary
---2. Write a SQL query to display employees who belong to the HR department
SELECT * FROM Employees WHERE department = 'HR' ORDER BY salary
---3. Write a SQL query to display employees whose salary is greater than 50,000
SELECT * FROM Employees WHERE salary > 50000 ORDER BY salary
---4. Write a SQL query to display employees whose salary is less than 30,000
SELECT * FROM Employees WHERE salary < 30000 ORDER BY salary
---5. Write a SQL query to display employees whose salary is equal to 40,000
SELECT * FROM Employees WHERE salary = 40000 ORDER BY salary
---6. Write a SQL query to display employees whose salary is greater than or equal to 60,000
SELECT * FROM Employees WHERE salary >= 60000 ORDER BY salary
---7. Write a SQL query to display employees whose salary is less than or equal to 35,000
SELECT * FROM Employees WHERE salary <= 35000 ORDER BY salary
---8. Write a SQL query to display employees whose city is Hyderabad
SELECT * FROM Employees WHERE city = 'Hyderabad' ORDER BY salary
---9. Write a SQL query to display employees whose employment status is Active
SELECT * FROM Employees WHERE status = 'Active' ORDER BY salary
---10. Write a SQL query to display employees whose department ID is 101
SELECT * FROM Employees WHERE dept_id = 101 ORDER BY salary
---11. Write a SQL query to display employees who belong to the IT department AND have a salary greater than 50,000
SELECT * FROM Employees WHERE department = 'IT' AND salary > 50000 ORDER BY salary
---12. Write a SQL query to display employees who belong to HR AND work in Hyderabad
SELECT * FROM Employees WHERE department = 'HR' AND city = 'Hyderabad' ORDER BY salary
---13. Write a SQL query to display employees who belong to either the IT OR HR department
SELECT * FROM Employees WHERE department IN ('IT','HR') ORDER BY salary
---14. Write a SQL query to display employees whose salary is less than 30,000 OR greater than 70,000
SELECT * FROM Employees WHERE (salary < 30000) OR (salary > 70000) order by salary
---15. Write a SQL query to display employees who are Active AND have a salary greater than or equal to 40,000
SELECT * FROM Employees WHERE status = 'Active' AND salary >= 40000 ORDER BY salary
---16. Write a SQL query to display employees who belong to departments 101, 102, or 103
SELECT * FROM Employees WHERE dept_id IN (101,102,103) ORDER BY dept_id
---17. Write a SQL query to display employees whose salary is between 30,000 and 60,000
SELECT * FROM Employees WHERE salary BETWEEN 30000 AND 60000 ORDER BY salary
---18. Write a SQL query to display employees whose names start with the letter 'A'
SELECT * FROM Employees WHERE emp_name LIKE 'A%' ORDER BY salary
---19. Write a SQL query to display employees whose names end with the letter 'n'
SELECT * FROM Employees WHERE emp_name LIKE '%n' ORDER BY salary
---20. Write a SQL query to display employees whose department ID is NULL
SELECT * FROM Employees WHERE dept_id IS NULL