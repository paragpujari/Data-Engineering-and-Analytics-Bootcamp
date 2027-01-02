-----------------------------------------------------ROW NUMBER-----------------------------------------------------------------------------------
---1.	Assign a unique row number to every employee
/*
	- Display all employee details.
	- Generate row numbers starting from 1.
	- Order employees by emp_id in ascending order.
*/
SELECT ROW_NUMBER()OVER(ORDER BY emp_id ASC) AS Row_No,* FROM Employees ORDER BY emp_id ASC
---2. Assign row numbers to employees based on salary.
/*
	- Display emp_name, department, salary.
	- Generate row numbers based on salary in descending order.
	- Highest salary should receive row number 1.
*/
SELECT ROW_NUMBER()OVER(ORDER BY salary DESC) AS Row_no,emp_name,department,salary FROM Employees ORDER BY salary DESC
---3.	Assign row numbers separately within each department.
/*
	- Display emp_name, department, salary.
	- Generate row numbers using PARTITION BY department.
	- Order employees by salary in descending order.
	- Each department should start numbering from 1.
*/
SELECT ROW_NUMBER()OVER(PARTITION BY department ORDER BY salary DESC) AS Row_no,emp_name,department,salary
FROM Employees 
---4.	Find the first employee in each department based on salary
/*
	- Display emp_name, department, and salary.
	- Use ROW_NUMBER().
	- Find the employee with the highest salary in each department.
*/
;with cte as(
SELECT ROW_NUMBER()OVER(PARTITION BY department ORDER BY salary DESC) AS Row_no,emp_name,department,salary FROM Employees
)
SELECT * FROM cte WHERE Row_no = 1
---5.	Find the second-highest-paid employee in each department
/*
	- Display emp_name, department, and salary.
	- Assign row numbers separately within each department.
	- Return only employees with row number 2.
*/
;with cte as(
	SELECT ROW_NUMBER()OVER(PARTITION BY department ORDER BY salary DESC) AS Row_no,emp_name,department,salary FROM Employees
)
SELECT * FROM cte WHERE Row_no = 2
---6. Find the top 3 highest-paid employees in the company.
/*
	- Display emp_name, department, and salary.
	- Generate row numbers based on salary in descending order.
	- Return only the first 3 employees.
*/
;with cte as(
	SELECT ROW_NUMBER()OVER(ORDER BY salary DESC) AS Row_no,emp_name,department,salary FROM Employees
)
SELECT * FROM cte WHERE Row_no IN (1,2,3)
---7. Find the top 2 highest-paid employees in each department
/*
	- Display emp_name, department, and salary.
	- Use PARTITION BY department.
	- Return employees whose row numbers are 1 or 2.
*/
;with cte as(
	SELECT ROW_NUMBER()OVER(PARTITION BY department ORDER BY salary DESC) AS Row_no,emp_name, department,salary FROM Employees
)
SELECT * FROM cte WHERE Row_no IN (1,2)
---8. Generate row numbers based on employee hire date
/*
	- Display emp_name, Hire_Date.
	- Assign row numbers in ascending order of Hire_Date.
	- The earliest hired employee should receive row number 1.
*/
;with cte as(
	SELECT ROW_NUMBER()OVER(ORDER BY Hire_Date ASC) AS Row_no,emp_name, Hire_Date FROM Employees
)
SELECT * FROM cte
---9. Find the latest hired employee in each department
/*
	- Display emp_name, department, and Hire_Date.
	- Generate row numbers separately within each department.
	- Order by Hire_Date in descending order.
	- Return only the latest hired employee from each department.
*/
;with cte as(
	SELECT ROW_NUMBER() OVER(PARTITION BY department ORDER BY Hire_Date DESC) AS Row_no,emp_name,department,Hire_Date FROM Employees
)
SELECT * FROM cte WHERE Row_no = 1
---10.	Generate row numbers based on department and salary
/*
	- Display emp_name, department, and salary.
	- Generate row numbers separately within each department.
	- Sort employees by salary in descending order.
	- If salaries are equal, sort by emp_name in ascending order
*/
;with cte as(
	SELECT ROW_NUMBER()OVER(PARTITION BY department ORDER BY salary DESC,emp_name ASC) AS Row_no,emp_name, department,salary FROM Employees
)
SELECT * FROM cte