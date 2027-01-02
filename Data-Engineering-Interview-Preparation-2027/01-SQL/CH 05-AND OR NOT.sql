-------------------------------------------------AND OR NOT---------------------------------------------------------------------------------
---Q1. Write a SQL query to display employees who belong to the IT department and have a salary greater than 100000
SELECT * FROM Employees WHERE department IN ('IT') AND salary > 100000 ORDER BY salary
---Q2. Display employees who belong to the HR department and live in Mumbai.
SELECT * FROM Employees WHERE department = 'HR' AND city = 'Mumbai' ORDER BY salary
---Q3. Find employees whose salary is greater than 60000 and less than 150000
SELECT * FROM Employees WHERE salary > 60000 AND salary < 150000 ORDER BY salary
---Q4. Display employees who are Active and belong to the IT department.
SELECT * FROM Employees WHERE status = 'Active' AND department = 'IT' ORDER BY salary
---Q5. Find employees who were hired after 2023-01-01 and before 2024-01-01
SELECT * FROM Employees WHERE Hire_Date > '2023-01-01' AND Hire_Date < '2024-01-01' ORDER BY Hire_Date
---Q6. Display employees who belong to the Finance department and have a salary greater than or equal to 75000
SELECT * FROM Employees WHERE department = 'Finance' AND salary >= 75000 ORDER BY salary
---Q7. Find employees who live in Delhi and have an Inactive status.
SELECT * FROM Employees WHERE city = 'Delhi' AND status = 'Inactive' ORDER BY salary
---Q8. Display employees who belong to either the IT or HR department
SELECT * FROM Employees WHERE department IN ('IT','HR') ORDER BY salary
---Q9. Find employees who live in either Delhi or Mumbai
SELECT * FROM Employees WHERE city = 'Delhi' OR city = 'Mumbai' ORDER BY salary
---Q10. Display employees whose salary is less than 60000 or greater than 150000
SELECT * FROM Employees WHERE (salary < 60000) OR (salary > 150000) ORDER BY salary
---Q11. Find employees who belong to the Finance or Marketing department
SELECT * FROM Employees WHERE department IN ('Finance','Marketing') ORDER BY salary
---Q12. Display employees whose status is either Active or Inactive
SELECT * FROM Employees WHERE status IN ('Active','Inactive') ORDER BY salary
---Q13. Find employees who live in Pune or Bangalore and display all their details
SELECT * FROM Employees WHERE city IN ('Pune','Bangalore') ORDER BY salary
---Q14. Display employees who do not belong to the IT department
SELECT * FROM Employees WHERE NOT department = 'IT' ORDER BY salary
---Q15. Find employees whose status is not Inactive
SELECT * FROM Employees WHERE NOT status = 'Inactive' ORDER BY salary
---Q16. Display employees who do not live in Delhi
SELECT * FROM Employees WHERE NOT city = 'Delhi' ORDER BY salary
---Q17. Find employees whose salary is not equal to 60000
SELECT * FROM Employees WHERE NOT salary = 60000 ORDER BY salary
---Q18. Display employees who belong to the IT department or HR department and have a salary greater than 60000
SELECT * FROM Employees WHERE department IN ('IT','HR') AND salary > 60000 ORDER BY salary
---Q19. Find employees who are Active and do not belong to the Finance department
SELECT * FROM Employees WHERE status = 'Active' AND NOT department = 'Finance' ORDER BY salary
---Q20. Display employees who live in Delhi or Mumbai and have a salary greater than 60000, but do not belong to the HR department
SELECT * FROM Employees WHERE city IN ('Delhi','Mumbai') AND salary > 60000 AND NOT department = 'HR' ORDER BY salary