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
-----------------------------------------------------------Company Interview Preparation-------------------------------------------------------
---21. Find employees whose names start with 'A' from both tables using UNION
SELECT emp_id,emp_name,department,salary FROM Employees_2025 WHERE emp_name LIKE 'A%'
UNION
SELECT emp_id,emp_name,department,salary FROM Employees_2026 WHERE emp_name LIKE 'A%'
ORDER BY 1
---22. Retrieve employees from both tables whose salary is greater than the average salary of their respective table. Display employee details along with a column identifying the source table
SELECT emp_id, emp_name,department,salary,'Employees_2025' AS Source FROM Employees_2025 WHERE salary > (SELECT AVG(salary) AS Average_salary FROM Employees_2025)
UNION 
SELECT emp_id, emp_name,department,salary,'Employees_2026' AS Source FROM Employees_2026 WHERE salary > (SELECT AVG(salary) AS Average_salary FROM Employees_2026)
ORDER BY 4
---23. Combine both tables and find employees who have the same name but different employee IDs
;with cte as(
SELECT emp_id, emp_name, department,salary, 'Employees_2025' AS Source FROM Employees_2025
UNION ALL
SELECT emp_id, emp_name, department,salary, 'Employees_2026' AS Source FROM Employees_2026
),cte1 as(
SELECT * FROM cte WHERE  Source = 'Employees_2025'
),cte11 as(
SELECT * FROM cte WHERE  Source = 'Employees_2026'
)
SELECT 
a.emp_id                                                            ,
a.emp_name                                                          ,
a.department                                                        ,
a.salary
FROM  cte1 a
JOIN  cte11 b
ON    a.emp_name = b.emp_name
WHERE a.emp_id <> b.emp_id

SELECT * FROM Employees_2026
---24. Retrieve employees from both tables whose salary is NULL
SELECT emp_id, emp_name, department,salary FROM Employees_2025 WHERE salary IS NULL
UNION ALL
SELECT emp_id, emp_name, department,salary FROM Employees_2026 WHERE salary IS NULL
ORDER BY 1
---25. Combine both tables and display the top 3 highest-paid employees from each department
;with cte as(
SELECT emp_id, emp_name, department,salary FROM Employees_2025
UNION ALL
SELECT emp_id, emp_name, department,salary FROM Employees_2026
),cte1 as(
SELECT *,DENSE_RANK()OVER(PARTITION BY department ORDER BY salary DESC) AS ranks
FROM cte
)
SELECT * FROM cte1 WHERE ranks IN (1,2,3)
---26. Find employees who have the same employee ID in both tables but have different salary values
;with cte1 as(
SELECT emp_id, emp_name, department,salary,'Employees_2025' AS Source FROM Employees_2025 WHERE salary IS NOT NULL
UNION ALL
SELECT emp_id, emp_name, department,salary,'Employees_2026' AS Source FROM Employees_2026 WHERE salary IS NOT NULL
),cte2 as(
SELECT * FROM cte1 WHERE Source = 'Employees_2025'
),cte3 as(
SELECT * FROM cte1 WHERE Source = 'Employees_2026'
)
SELECT *
FROM cte2 a
JOIN cte3 b
ON   a.emp_id = b.emp_id
WHERE a.salary <> b.salary
---27. Combine both tables and find the employees who have joined only once based on their employee ID
;with cte as(
SELECT emp_id, emp_name, department,salary FROM Employees_2025
UNION ALL
SELECT emp_id, emp_name, department,salary FROM Employees_2026
)
SELECT emp_id,emp_name
FROM cte
GROUP BY emp_id,emp_name
HAVING COUNT(1)=1
ORDER BY 1
---28.
/*
    Find employees whose salary has increased or decreased between 2025 and 2026.

    Compare employees using emp_id and display:
    - Employee ID
    - Employee Name
    - 2025 Salary
    - 2026 Salary
    - Salary Difference
    - Salary Status (Increased/Decreased/No Change)
*/
;with cte as(
SELECT *,'2025' AS Source_Year FROM Employees_2025
UNION ALL
SELECT *,'2026' AS Source_Year FROM Employees_2026
),cte1 as(
SELECT *,ROW_NUMBER()OVER(PARTITION BY emp_id, emp_name ORDER BY Source_Year) as Row
FROM cte
),cte2 as(
SELECT * FROM cte1 WHERE Row in (2)
),cte3 as(
SELECT * FROM cte where emp_id IN (SELECT emp_id FROM cte2)
)
SELECT 
emp_id                              AS              [Employee ID]                                       ,
emp_name                            AS              [Employee Name]                                     ,
[2025]                              AS              [2025 Salary]                                       ,
[2026]                              AS              [2026 Salary]                                       ,
[2026]-[2025]                       AS              [Salary Difference]                                 ,
CASE WHEN  [2026] > [2025]          THEN        'Increased'
     WHEN  [2025] > [2026]          THEN        'Decreased'
                                    ELSE        'No Change'
                                    END AS      [Salary Status]
FROM cte3
PIVOT(
SUM(salary)
FOR Source_Year IN ([2025],[2026])
)p
---29. Combine both tables and find the second-highest salary across both tables
SELECT emp_id, emp_name,department,salary,city,'Employees_2025' AS Source FROM Employees_2025 WHERE salary IN(
SELECT MAX(salary) AS Second_Highest_salary FROM Employees_2025 WHERE salary <(
SELECT MAX(Salary) AS Highest_salary FROM Employees_2025 
)
)
UNION ALL
SELECT emp_id, emp_name,department,salary,city,'Employees_2026' AS Source  FROM Employees_2026 WHERE salary IN(
SELECT MAX(salary) AS Second_Highest_salary FROM Employees_2026 WHERE salary <(
SELECT MAX(Salary) AS Highest_salary FROM Employees_2026 
)
)
ORDER BY 1
---30. Find the department-wise maximum and minimum salary after combining both tables
;with cte as(
SELECT emp_id, emp_name,department,salary FROM Employees_2025
UNION ALL
SELECT emp_id, emp_name,department,salary FROM Employees_2026
)
SELECT department, MIN(salary) AS Minimum_salary, MAX(salary) AS Maximum_salary
FROM cte
GROUP BY department
ORDER BY 1
---31. Find employees who exist in either Employees_2025 or Employees_2026 but not in both tables based on emp_id. Use UNION ALL and appropriate grouping logic
;with cte as(
SELECT emp_id, emp_name,department,salary FROM Employees_2025
UNION ALL
SELECT emp_id, emp_name,department,salary FROM Employees_2026
),cte1 as(
SELECT 
emp_id    ,emp_name  
FROM cte
GROUP BY emp_id    ,emp_name
)
--SELECT * FROM cte1
,cte2 as(
SELECT emp_id, emp_name
FROM Employees_2026
GROUP BY emp_id, emp_name
)
--SELECT * FROM cte2
,cte3 as(
SELECT emp_id  ,emp_name  FROM cte1 
EXCEPT
SELECT emp_id  ,emp_name  FROM cte2
),cte4 as(
SELECT *,'Employees_2025'AS Source_Table
FROM cte3
),cte5 as(
SELECT emp_id, emp_name
FROM Employees_2025
GROUP BY emp_id, emp_name
),cte6 as(
SELECT * FROM cte1 
EXCEPT
SELECT * FROM cte5
),cte7 as(
SELECT *,'Employees_2026'AS Source_Table 
FROM cte6
),cte8 as(
SELECT * FROM cte4
UNION
SELECT * FROM cte7
)
SELECT * FROM cte8
ORDER BY 1
---
/*
32. Identify employees whose complete records have changed between Employees_2025 and Employees_2026.

Compare employee ID, employee name, department, salary, and city.

Display the changed employee records
*/
;with cte as(
SELECT *,'2025' AS Source_Year FROM Employees_2025
UNION ALL
SELECT *,'2026' AS Source_Year FROM Employees_2026
),cte1 as(
SELECT *,ROW_NUMBER()OVER(PARTITION BY emp_id,emp_name ORDER BY Source_Year) as Row
FROM cte 
),cte2 as(
SELECT * FROM cte1 where Row in (2)
),cte3 as(
SELECT emp_id, emp_name,department,salary,city,Source_Year
FROM cte 
WHERE emp_id IN (SELECT emp_id FROM cte2)
),cte4 as(
SELECT * FROM cte3 WHERE Source_Year IN (2025)
),cte5 as(
SELECT * FROM cte3 WHERE Source_Year IN (2026)
)
SELECT 
a.emp_id                                                                                                    ,
CASE WHEN (a.emp_id = b.emp_id) THEN 'TRUE' ELSE 'FALSE' END AS Res_empid                                   ,
b.emp_id                                                                                                    ,
a.emp_name                                                                                                  ,
CASE WHEN (a.emp_name = b.emp_name) THEN 'TRUE' ELSE 'FALSE' END AS Res_empname                             ,
b.emp_name                                                                                                  ,
a.department                                                                                                ,
CASE WHEN (a.department = b.department) THEN 'TRUE' ELSE 'FALSE' END AS Res_department                      ,
b.department                                                                                                ,
a.salary                                                                                                    ,
CASE WHEN (a.salary = b.salary) THEN 'TRUE' ELSE 'FALSE' END AS Res_salary                                  ,
b.salary                                                                                                    ,
a.city                                                                                                      ,
CASE WHEN (a.city = b.city) THEN 'TRUE' ELSE 'FALSE' END AS Res_city                                        ,
b.city 
FROM cte4 a
JOIN          cte5 b
ON            a.emp_id = b.emp_id
/*
    Observations:

    (a.)    There is no change in the employee records between 2025 and 2026
*/
---33. Combine both tables and find the employees whose salary is higher than the overall average salary of both tables
;with cte as(
SELECT * FROM Employees_2025
UNION ALL
SELECT * FROM Employees_2026
),cte1 as(
SELECT *,AVG(salary)OVER() AS Overall_average_salary
FROM cte
)
SELECT * FROM cte1
WHERE salary > Overall_average_salary
ORDER BY salary
---34.
/*
Find the department-wise number of employees present in 2025 and 2026 separately after combining both tables.

Display:
- Department
- Total employees in 2025
- Total employees in 2026
- Difference in employee count
*/
;with cte as(
SELECT *,'2025' AS Source FROM Employees_2025
UNION ALL
SELECT *,'2026' AS Source FROM Employees_2026
),cte1 as(
SELECT department,Source, COUNT(emp_id) AS Total_employees
FROM cte
GROUP BY department,Source
)
SELECT 
department                                                                           ,
[2025]                                       AS              [Employees_2025]        ,
[2026]                                       AS              [Employees_2026]        ,
ISNULL([2026],0)  - ISNULL([2025] ,0)        AS              [Employee_count]
FROM cte1
PIVOT(
   SUM([Total_employees])
   FOR Source IN ([2025],[2026])
)AS p
ORDER BY department
---35.
/*
    Find the employees who appear in both tables and calculate their salary percentage change from 2025 to 2026.

Display:
- Employee ID
- Employee Name
- 2025 Salary
- 2026 Salary
- Percentage Change
Use UNION ALL or appropriate CTE logic
*/
;with cte as(
SELECT *,'2025' AS Source_Year FROM Employees_2025
UNION ALL
SELECT *,'2026' AS Source_Year FROM Employees_2026
),cte1 as(
SELECT *,ROW_NUMBER()OVER(PARTITION BY emp_id,emp_name ORDER BY Source_Year) as Row
FROM cte 
),cte2 as(
SELECT * FROM cte1 WHERE Row in (2)
),cte3 as(
SELECT 
*
FROM cte WHERE emp_id IN (SELECT emp_id FROM cte2)
)
SELECT 
emp_id                                                           AS                  [Employee ID]                       ,
emp_name                                                         AS                  [Employee Name]                     ,
[2025]                                                           AS                  [2025 Salary]                       ,
[2026]                                                           AS                  [2026 Salary]                       ,
CONVERT(NUMERIC(10,2),([2026] - [2025])/ISNULL([2025],0))        AS     [Percentage Salary Change]
FROM cte3
PIVOT(
SUM(salary)
FOR Source_Year IN ([2025],[2026])
)p
