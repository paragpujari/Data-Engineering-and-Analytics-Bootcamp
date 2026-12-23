----------------------------------------------UNION UNION ALL----------------------------------------------------------------------------------
---1.	Write a SQL query to combine all records from Employees_2025 and Employees_2026 using UNION
SELECT emp_id, emp_name, department, salary, city FROM Employees_2025
UNION 
SELECT emp_id, emp_name, department, salary, city FROM Employees_2026
ORDER BY 1
---2.	Write a SQL query to combine all records from both tables using UNION ALL
SELECT emp_id, emp_name, department, salary, city FROM Employees_2025
UNION ALL
SELECT emp_id, emp_name, department, salary, city FROM Employees_2026
ORDER BY 1
/*
	Observations:---

	(a.)	In the first query, we have combined both the tables of Employees_2025 and Employees_2026 using UNION and got all the unique records from both the tables.

	(b.)	In the second query, we have combines both the tables of Employees_2025 and Employees_2026 using UNION ALL and got all the records including the duplicates from both the tables.
*/
---3.	Write a query to retrieve unique employee names from both tables
SELECT emp_name AS Name FROM Employees_2025
UNION
SELECT emp_name AS Name FROM Employees_2026
ORDER BY 1
---4.	Write a query to retrieve all employee names from both tables, including duplicates
SELECT emp_name AS Name  FROM Employees_2025 
UNION ALL
SELECT emp_name AS Name FROM Employees_2026 
ORDER BY 1
---5.	Write a query to combine employee records from both tables and display only emp_id, emp_name and department
SELECT emp_id, emp_name,department FROM Employees_2025 
UNION 
SELECT emp_id, emp_name,department FROM Employees_2026 
ORDER BY 1
---6.	Retrieve employees from both tables who belong to the IT department using UNION
SELECT emp_id, emp_name,department,salary,city FROM Employees_2025 WHERE Department IN ('IT')
UNION
SELECT emp_id, emp_name,department,salary,city FROM Employees_2026 WHERE Department IN ('IT')
order by 1
---7.  Retrieve employees earning more than ₹50,000 from both tables using UNION ALL
SELECT emp_id, emp_name,department,salary,city FROM Employees_2025  WHERE salary > 50000
UNION ALL
SELECT emp_id, emp_name,department,salary,city FROM Employees_2026  WHERE salary > 50000
ORDER BY 1
---8.	Combine employees from both tables who belong to either Delhi or Mumbai
SELECT emp_id, emp_name,department,salary,city FROM Employees_2025 WHERE city IN ('Delhi','Mumbai')
UNION
SELECT emp_id, emp_name,department,salary,city FROM Employees_2026 WHERE city IN ('Delhi','Mumbai')
ORDER BY 1
---9.	Retrieve unique employee records from both tables and sort the result by salary in descending order
;with cte as(
SELECT emp_id, emp_name,department,salary,city FROM Employees_2025 
UNION
SELECT emp_id, emp_name,department,salary,city FROM Employees_2026
)
SELECT ROW_NUMBER()OVER(PARTITION BY emp_id ORDER BY salary DESC) AS Rwn,* FROM cte 
ORDER BY salary DESC
---10.	Retrieve employees from both tables whose salary is between ₹40,000 and ₹60,000
SELECT emp_id, emp_name,department,salary,city FROM Employees_2025  WHERE salary BETWEEN 40000 AND 60000
UNION
SELECT emp_id, emp_name,department,salary,city FROM Employees_2026  WHERE salary BETWEEN 40000 AND 60000
ORDER BY 1 
---11.	Combine both employee tables and display the total number of unique employee records
SELECT COUNT(1) AS Total_unique_records FROM(
SELECT emp_id, emp_name,department,salary,city FROM Employees_2025 
UNION
SELECT emp_id, emp_name,department,salary,city FROM Employees_2026
)a
---12.	Find the total number of records after combining both tables using UNION ALL
SELECT COUNT(1) AS Total_employee_records FROM(
SELECT emp_id, emp_name,department,salary,city FROM Employees_2025
UNION ALL
SELECT emp_id, emp_name,department,salary,city FROM Employees_2026
)a;
---13.	Find employees who appear in both tables using UNION ALL concept
;with cte as(
SELECT emp_id, emp_name,department,salary,city FROM Employees_2025
UNION ALL
SELECT emp_id, emp_name,department,salary,city FROM Employees_2026
)
SELECT 
emp_id, emp_name,department,salary,city
FROM cte
GROUP BY emp_id, emp_name,department,salary,city
HAVING COUNT(1) > 1
---14.	Retrieve employees from both tables and add a new column named Source_Table to identify their original table
SELECT emp_id, emp_name,department,salary,city,'Employees_2025' AS Source_Table FROM Employees_2025
UNION ALL
SELECT emp_id, emp_name,department,salary,city,'Employees_2026' AS Source_Table FROM Employees_2026
ORDER BY 1
---15.	Combine both tables and display unique employee records belonging to the HR and Finance departments
SELECT emp_id, emp_name,department,salary,city FROM Employees_2025 WHERE department IN ('HR','Finance')
UNION 
SELECT emp_id, emp_name,department,salary,city FROM Employees_2026 WHERE department IN ('HR','Finance')
ORDER BY 1
---16.	Find duplicate employee records across both tables using UNION ALL and GROUP BY
;WITH CTE1 AS
(
    SELECT emp_id
    FROM
    (
        SELECT emp_id, 'Employees_2025' AS Source_Table
        FROM Employees_2025

        UNION ALL

        SELECT emp_id, 'Employees_2026' AS Source_Table
        FROM Employees_2026
    ) A
    GROUP BY emp_id
    HAVING COUNT(DISTINCT Source_Table) = 2
)
SELECT * FROM CTE1
---17. Find employees who exist in both tables based on emp_id
SELECT 
a.emp_id									,
a.emp_name									,
a.department								,
a.salary									,
a.city
FROM Employees_2025 a
INNER JOIN Employees_2026 b
ON   a.emp_id = b.emp_id
---18.	Find employees who exist in Employees_2025 but do not exist in Employees_2026
SELECT emp_id, emp_name,department,salary,city FROM Employees_2025
EXCEPT
SELECT emp_id, emp_name,department,salary,city FROM Employees_2026
ORDER BY 1
---19. Combine both tables using UNION ALL and find the highest-paid employee
;with cte as(
SELECT emp_id, emp_name,department,salary,city FROM Employees_2025
UNION ALL
SELECT emp_id, emp_name,department,salary,city FROM Employees_2026
)
SELECT TOP 1 * FROM cte
ORDER BY salary DESC
---20.	Combine both tables using UNION ALL and find the department-wise total salary and employee count
;with cte as(
SELECT emp_id, emp_name,department,salary,city FROM Employees_2025
UNION ALL
SELECT emp_id, emp_name,department,salary,city FROM Employees_2026
)
SELECT department,SUM(salary) AS Total_Salary,COUNT(1) AS Total_employees
FROM cte
GROUP BY department
ORDER BY 2 DESC, 3 DESC
