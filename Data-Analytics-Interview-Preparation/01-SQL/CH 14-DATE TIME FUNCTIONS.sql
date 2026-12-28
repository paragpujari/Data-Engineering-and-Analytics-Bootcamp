------------------------------------------------------DATE AND TIME FUNCTIONS----------------------------------------------------------------------------
---1.  Write a SQL query to display the current system date and time using the appropriate date and time function.
SELECT GETDATE() AS Current_date_time;
---2. Write a SQL query to display the current date without the time portion.
SELECT CONVERT(DATE,GETDATE()) AS Current_Dates;
---3. Write a SQL query to display the employee name, hire date and current date for all employees.
SELECT emp_name, Hire_Date,CONVERT(DATE,GETDATE()) AS Current_Dates FROM Employees 
---4. Write a SQL query to extract the year from the Hire_Date column of the Employees table. Display employee name and hire year.
SELECT emp_name,YEAR(Hire_Date) AS Hire_Year FROM Employees WHERE Hire_Date IS NOT NULL ORDER BY Hire_Date
---5. Write a SQL query to extract the month from the Hire_Date column. Display employee name, hire date and hire month.
SELECT emp_name, Hire_Date,MONTH(Hire_Date) AS Hire_Month FROM Employees WHERE Hire_Date IS NOT NULL ORDER BY Hire_Date
---6. Write a SQL query to extract the day from the Hire_Date column. Display employee name, hire date and hire day.
SELECT emp_name, Hire_Date,DAY(Hire_Date) AS Hire_Day FROM Employees WHERE Hire_Date IS NOT NULL ORDER BY Hire_Date
---7. Write a SQL query to display the employee name and the weekday name on which each employee was hired.
SELECT emp_name,Hire_Date,DATENAME(WEEKDAY,Hire_Date) AS Week_name FROM Employees WHERE Hire_Date IS NOT NULL ORDER BY 2
---8. Write a SQL query to display the employee name and the last day of the month in which each employee was hired.
SELECT emp_name,Hire_Date,EOMONTH(Hire_Date) AS Last_day FROM Employees WHERE Hire_Date IS NOT NULL ORDER BY Hire_Date
---9. Write a SQL query to calculate the total number of years each employee has worked in the company based on Hire_Date
;with cte as(
SELECT emp_name,Hire_Date,CONVERT(DATE,GETDATE()) AS Present_Date ,DATEDIFF(YEAR,Hire_Date,CONVERT(DATE,GETDATE())) AS Age
FROM Employees 
WHERE Hire_Date IS NOT NULL
),cte1 as(
SELECT *,DATEADD(YEAR,Age,Hire_Date) AS new_present_dates
FROM cte
)
SELECT *,CASE WHEN new_present_dates > Present_Date THEN Age-1 ELSE Age END AS Years_experience
FROM cte1
---10.  Write a SQL query to calculate the total number of months each employee has worked in the company
;with cte as(
SELECT emp_name,Hire_Date,CONVERT(DATE,GETDATE()) AS Present_Date ,DATEDIFF(MONTH,Hire_Date,CONVERT(DATE,GETDATE())) AS Age
FROM Employees 
WHERE Hire_Date IS NOT NULL
),cte1 as(
SELECT *,DATEADD(MONTH,Age,Hire_Date) AS new_present_dates
FROM cte
)
SELECT *,CASE WHEN new_present_dates > Present_Date THEN Age-1 ELSE Age END AS Months_experience
FROM cte1
---11. Write a SQL query to calculate the total number of days each employee has worked in the company
;with cte as(
SELECT emp_name,Hire_Date,CONVERT(DATE,GETDATE()) AS Present_Date ,DATEDIFF(DAY,Hire_Date,CONVERT(DATE,GETDATE())) AS Age
FROM Employees 
WHERE Hire_Date IS NOT NULL
)
,cte1 as(
SELECT *,DATEADD(DAY,Age,Hire_Date) AS new_present_dates
FROM cte
)
SELECT *,CASE WHEN new_present_dates > Present_Date THEN Age-1 ELSE Age END AS Days_experience
FROM cte1
---12. Write a SQL query to display employees who joined the company in the year 2023
;with cte as(
SELECT *,YEAR(Hire_Date) AS Hire_Year FROM Employees WHERE Hire_Date IS NOT NULL 
)
SELECT 
emp_name																,
Hire_Year
FROM cte WHERE Hire_Year = '2023'
ORDER BY 1
---13. Write a SQL query to display employees who joined the company in the month of October, irrespective of the year.
;with cte as(
SELECT *,MONTH(Hire_Date) AS Hire_Month FROM Employees WHERE Hire_Date IS NOT NULL
)
SELECT 
emp_name																		,
Hire_Date
FROM cte WHERE Hire_Month IN (10)
ORDER BY Hire_Date
---14. Write a SQL query to display employees who joined during the last 3 years based on the current date
;with cte as(
SELECT * FROM Employees WHERE Hire_Date IS NOT NULL
)
SELECT * FROM cte WHERE Hire_Date >= DATEADD(YEAR,-3,CONVERT(DATE,GETDATE()))
ORDER BY Hire_Date
---15. Write a SQL query to display employee name, birth date and age in completed years
;with cte as(
SELECT emp_name,
birth_date,
CONVERT(DATE,GETDATE()) AS Present_Date , 
DATEDIFF(YEAR, birth_date, CONVERT(DATE,GETDATE())) AS Age
FROM Employees 
WHERE birth_date IS NOT NULL
),cte11 as(
SELECT *,DATEADD(YEAR,Age,birth_date) as new_birth_date
FROM cte
)
SELECT * , CASE WHEN new_birth_date > Present_Date THEN Age-1 ELSE Age END AS ages
FROM cte11
---16. Write a SQL query to display employee name and the date on which each employee will complete 5 years in the company.
SELECT emp_name,DATEADD(YEAR,5,Hire_Date) AS Five_year_completion_date FROM Employees WHERE Hire_Date IS NOT NULL ORDER BY Hire_Date
--- 17. Write a SQL query to find employees who joined the company on a weekend (Saturday or Sunday)
;with cte as(
SELECT *,DATENAME(WEEKDAY,Hire_Date) as weeks FROM Employees WHERE Hire_Date IS NOT NULL
)
SELECT * FROM cte 
WHERE weeks IN ('Saturday','Sunday')
ORDER BY Hire_Date
---18. Write a SQL query to identify employees who joined the company on the first day of a month
;with cte as(
 SELECT * FROM Employees WHERE Hire_Date IS NOT NULL
)
SELECT 
emp_name											,
Hire_Date
FROM cte
WHERE DAY(Hire_Date) = '01'
ORDER BY Hire_Date
--- 19. Write a SQL query to identify employees who joined the company during the last 30 days
;with cte as(
SELECT * FROM Employees WHERE Hire_Date IS NOT NULL 
)
SELECT * FROM cte
WHERE Hire_Date >= DATEADD(DAY,-30,CONVERT(DATE,GETDATE()))
ORDER BY Hire_Date
--- 20. Write a SQL query to display the number of employees hired in each year. Display hire year and total employees hired
SELECT 
YEAR(Hire_Date) AS Years				,
COUNT(1) AS Total_employees
FROM Employees WHERE Hire_Date IS NOT NULL
GROUP BY
YEAR(Hire_Date)
ORDER BY 2 DESC
--- 21. Write a SQL query to display the number of employees hired in each month. Display month name and total employees hired
SELECT 
DATENAME(MONTH,Hire_Date) AS Months				,
COUNT(1) AS Total_employees
FROM Employees WHERE Hire_Date IS NOT NULL
GROUP BY
DATENAME(MONTH,Hire_Date)
ORDER BY 2 DESC
---22. Write a SQL query to find the earliest and latest hire dates from the Employees table
SELECT MIN(Hire_Date) AS Earliest_Hire_Date, MAX(Hire_Date) AS Latest_Hire_Date
FROM Employees 
WHERE Hire_Date IS NOT NULL
---23. Write a SQL query to display customer orders placed in June 2026. Display customer ID, order date and order amount
SELECT customer_id,order_date,order_amount
FROM orders 
WHERE YEAR(order_date) = '2026' AND MONTH(order_date) = '06' 
ORDER BY order_date
---24. Accenture: Write a SQL query to find employees who joined the company in the current year. Display employee name and hire date
SELECT * FROM Employees WHERE Hire_Date IS NOT NULL AND YEAR(Hire_Date) = YEAR(GETDATE()) ORDER BY Hire_Date
---25. Cognizant: Write a SQL query to calculate the number of days between each employee's Hire_Date and the current date
SELECT *,DATEDIFF(DAY,Hire_Date,CONVERT(DATE,GETDATE())) AS Total_days FROM Employees WHERE Hire_Date IS NOT NULL ORDER BY Hire_Date
---26. Deloitte: Write a SQL query to find employees who joined in the first quarter (January, February and March) of any year
SELECT * FROM Employees WHERE Hire_Date IS NOT NULL AND MONTH(Hire_Date) IN (1,2,3) ORDER BY Hire_Date
---27. IBM: Write a SQL query to display the total number of orders placed in each month of 2026. Display month name and total orders
SELECT YEAR(order_date) AS Years , MONTH(order_date) AS Months, COUNT(1) AS Total_orders
FROM orders 
WHERE order_date IS NOT NULL 
GROUP BY YEAR(order_date) , MONTH(order_date)
HAVING YEAR(order_date) = '2026'
ORDER BY 3 DESC
---28. Walmart: Write a SQL query to identify customers who placed orders within the last 7 days based on the current date. Display customer ID and order date.
SELECT customer_id,order_date FROM orders WHERE order_date >= DATEADD(DAY,-7,CONVERT(DATE,GETDATE())) order by 2 desc
---29. Company-oriented: Write a SQL query to find the employees who have their birthday in the current month. Display employee name and birth date.
SELECT * FROM Employees WHERE birth_date IS NOT NULL AND MONTH(birth_date) = MONTH(CONVERT(DATE,GETDATE())) ORDER BY birth_date
---30. Company-oriented: Write a SQL query to calculate the difference in days between consecutive order dates for each customer. Display customer ID, order date and the number of days between orders.
;with cte as(
SELECT *,LEAD(order_date)OVER(PARTITION BY customer_id ORDER BY order_date) AS Next_dates FROM orders WHERE order_date IS NOT NULL
)
SELECT *,DATEDIFF(DAY,order_date,Next_dates) AS Days
FROM cte