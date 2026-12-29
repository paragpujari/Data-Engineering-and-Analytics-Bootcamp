-------------------------------------------------SQL Fundamentals---------------------------------------------------------------------------------
---1. Write a SQL query to display all columns and records from the Employees table
SELECT * FROM Employees
---2. Write a SQL query to display only employee name, department and salary from the Employees table
SELECT emp_name,department,salary FROM Employees
---3. Write a SQL query to display the employee name and salary with different column aliases: Employee_Name and Monthly_Salary
SELECT emp_name AS Employee_Name, salary AS Monthly_Salary FROM Employees ORDER BY 2
---4. Write a SQL query to display the first 5 records from the Employees table
SELECT TOP 5 * FROM Employees
---5. Write a SQL query to display employees whose salary is greater than ₹80,000
SELECT * FROM Employees WHERE salary > 80000 order by salary
---6. Write a SQL query to display employees who belong to the IT department
SELECT * FROM Employees WHERE department = 'IT' ORDER BY salary
---7. Write a SQL query to display employees who belong to either IT or Finance departments
SELECT * FROM Employees WHERE department = 'IT' OR department = 'Finance' ORDER BY salary
---8. Write a SQL query to display employees whose salary is between ₹60,000 and ₹1,20,000
SELECT * FROM Employees WHERE salary BETWEEN 60000 AND 120000 ORDER BY salary
---9. Write a SQL query to display employees who are not from Delhi
SELECT * FROM Employees WHERE city <> 'Delhi' ORDER BY salary
---10. Write a SQL query to display employees whose status is Active and department is IT
SELECT * FROM Employees WHERE status = 'Active' AND department = 'IT' ORDER BY salary
---11. Write a SQL query to display all unique department names from the Employees table
SELECT DISTINCT department AS Unique_department FROM Employees
---12. Write a SQL query to display employees in ascending order of their salary
SELECT * FROM Employees ORDER BY Salary ASC
---13. Write a SQL query to display employees in descending order of their salary
SELECT * FROM Employees ORDER BY Salary DESC
---14. Write a SQL query to display employees sorted first by department in ascending order and then by salary in descending order
SELECT * FROM Employees ORDER BY department ASC, salary DESC
---15. Write a SQL query to display employees whose names start with the letter 'A'
SELECT * FROM Employees WHERE emp_name LIKE 'A%' ORDER BY salary ASC
---16. Write a SQL query to display employees whose names end with the letter 'a'
SELECT * FROM Employees WHERE emp_name LIKE '%a' ORDER BY salary ASC
---17. Write a SQL query to display employees whose names contain the substring 'ha'
SELECT * FROM Employees WHERE emp_name LIKE '%ha%' ORDER BY salary ASC
---18. Write a SQL query to display employees whose names have exactly 5 characters
SELECT * FROM Employees WHERE emp_name LIKE '_____' ORDER BY salary ASC
---19. Write a SQL query to identify employees whose salary is NULL
SELECT * FROM Employees WHERE salary IS NULL
---20. Write a SQL query to display employees whose email address is not NULL
SELECT * FROM Employees WHERE email IS NULL