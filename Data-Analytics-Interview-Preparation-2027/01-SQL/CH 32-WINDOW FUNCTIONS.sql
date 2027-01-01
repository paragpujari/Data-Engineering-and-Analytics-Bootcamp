-----------------------------------------------Window Functions------------------------------------------------------------------------------------
---1. Write a SQL query to display all employee details along with a unique sequential row number
SELECT ROW_NUMBER()OVER(ORDER BY emp_id) AS Row,* FROM Employees
---2. Write a SQL query to assign a row number to employees based on their salary in descending order
SELECT ROW_NUMBER()OVER(ORDER BY salary DESC) AS Row,* FROM Employees ORDER BY salary DESC
---3. Write a SQL query to assign a row number to employees within each department based on their salary in descending order
SELECT ROW_NUMBER()OVER(PARTITION BY department ORDER BY salary DESC) AS Row,* FROM Employees ORDER BY salary DESC
---4. Write a SQL query to find the highest-paid employee in each department using ROW_NUMBER()
;with cte as(
SELECT ROW_NUMBER()OVER(PARTITION BY department ORDER BY salary DESC) AS Row,* FROM Employees WHERE department IS NOT NULL AND salary IS NOT NULL
)
SELECT * FROM cte WHERE Row = 1
---5. Write a SQL query to find the second-highest-paid employee in each department using ROW_NUMBER()
;with cte as(
SELECT ROW_NUMBER()OVER(PARTITION BY department ORDER BY salary DESC) AS Row,* FROM Employees WHERE department IS NOT NULL AND salary IS NOT NULL
)
SELECT * FROM cte WHERE Row = 2
---6. Write a SQL query to display employee ID, employee name, salary, and salary rank based on salary in descending order
;with cte as(
SELECT emp_id		,		emp_name		,   salary ,	RANK()OVER(ORDER BY salary DESC) AS Salary_Rank FROM Employees WHERE emp_id IS NOT NULL
)
SELECT * FROM cte ORDER BY salary DESC
---7. Write a SQL query to rank employees based on salary within each department
;with cte as(
	SELECT RANK()OVER(PARTITION BY department ORDER BY salary DESC) AS Ranks,* FROM Employees
)
SELECT * FROM cte
---8. Write a SQL query to find the highest-paid employee using RANK()
;with cte as(
	SELECT RANK()OVER(ORDER BY salary DESC) AS Ranks,* FROM Employees
)
SELECT * FROM cte WHERE Ranks = 1
---9. Write a SQL query to find employees who have the second-highest salary using RANK()
;with cte as(
	SELECT RANK()OVER(ORDER BY salary DESC) AS Ranks,* FROM Employees
)
SELECT * FROM cte WHERE Ranks = 2
---10. Write a SQL query to display employee details along with their dense salary ranking in descending order
;with cte as(
	SELECT DENSE_RANK()OVER(ORDER BY salary DESC) AS Ranks,* FROM Employees 
)
SELECT * FROM cte
---11. Write a SQL query to assign a dense rank to employees within each department based on salary
;with cte as(
	SELECT DENSE_RANK()OVER(PARTITION BY department ORDER BY salary DESC) AS Ranks,* FROM Employees
)
SELECT * FROM cte
---12. Write a SQL query to find the second-highest salary using DENSE_RANK()
;with cte as(
	SELECT DENSE_RANK()OVER(ORDER BY salary DESC) AS Ranks,* FROM Employees
)
SELECT * FROM cte WHERE Ranks = 2
---13. Write a SQL query to find the top three highest-paid employees in each department using DENSE_RANK()
;with cte as(
	SELECT DENSE_RANK()OVER(PARTITION BY department ORDER BY salary DESC) AS Ranks,* FROM Employees
)
SELECT * FROM cte WHERE Ranks IN (1,2,3)
---14. Write a SQL query to divide all employees into 2 groups based on their salary
;with cte as(
	SELECT *,NTILE(2)OVER(ORDER BY salary) AS Ntile_group FROM Employees
)
SELECT * FROM cte
---15. Write a SQL query to divide all employees into 4 groups based on their salary in descending order
;with cte as(
	SELECT NTILE(4)OVER(ORDER BY salary DESC) AS Ntile_groups,* FROM Employees
)
SELECT * FROM cte
---16. Write a SQL query to divide employees into 3 groups within each department based on their salary
;with cte as(
	SELECT NTILE(3)OVER(PARTITION BY DEPARTMENT ORDER BY SALARY) AS Ntile_groups,* FROM Employees
)
SELECT * FROM cte
---17. Write a SQL query to display each employee's salary along with the overall average salary using AVG() as a window function
;with cte as(
	SELECT salary								AS		[Employee Salary]									,
		  AVG(salary) OVER()					AS		[Overall Average Salary]
		  FROM Employees
)
SELECT * FROM cte
ORDER BY 1
---18. Write a SQL query to display each employee's salary along with the total salary of all employees using SUM() as a window function
;with cte as(
	SELECT 
	salary										AS		[Employee Salary]									,
	SUM(salary)OVER()							AS		[Total Salary]
	FROM Employees
)
SELECT * FROM cte
ORDER BY 1
---19. Write a SQL query to display each employee's salary along with the maximum salary in their respective department using MAX() as a window function
;with cte as(
	SELECT 
	salary																AS		[Employee Salary]									,
	MAX(salary)OVER(PARTITION BY department)							AS		[Maximum Salary]
	FROM Employees
)
SELECT * FROM cte
ORDER BY 1
---20. Write a SQL query to display each employee's salary along with the minimum salary in their respective department using MIN() as a window function
;with cte as(
	SELECT 
	salary																AS			[Employee Salary]		,
	MIN(salary) OVER(PARTITION BY department)							AS			[Minimum Salary]
	FROM Employees
)
SELECT * FROM cte
ORDER BY 1