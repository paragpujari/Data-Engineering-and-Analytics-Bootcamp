--------------------------------------------------------DATE FUNCTIONS----------------------------------------------------------------------------------
---1.	Display all employees along with their hire date and extract the year from Hire_Date
SELECT emp_id, emp_name,salary,department,Hire_Date,YEAR(Hire_Date) AS Hire_Year FROM Employees ORDER BY 1
---2.	Display employee names along with the month number from their Hire_Date
SELECT emp_name,Hire_Date,MONTH(Hire_Date) AS Hire_month FROM Employees ORDER BY 1
---3.	Display employee names along with the day of the month on which they were hired
SELECT emp_id,emp_name,Hire_Date,DAY(Hire_Date) AS Hire_Day FROM Employees ORDER BY 1
---4.	Find all employees who were hired in the year 2023
SELECT emp_id,emp_name,Hire_Date FROM Employees WHERE YEAR(Hire_Date) = '2023' ORDER BY Hire_Date;
---5.	Display employee names along with their date of birth and calculate their age in years
;with cte as(
SELECT 
emp_name																																		,
birth_date																																		,
CONVERT(DATE,GETDATE())  AS Current_dates																										,
DATEDIFF(YEAR,birth_date,CONVERT(DATE,GETDATE()))   AS  Ages																					,
CASE WHEN DATEADD(YEAR,DATEDIFF(YEAR,birth_date,CONVERT(DATE,GETDATE())),birth_date) > CONVERT(DATE,GETDATE()) THEN 1 ELSE 0 END as new_ages
FROM Employees 
)
SELECT *,Ages-new_ages AS Actual_ages
FROM cte 
ORDER BY 1
---6.	Find employees who were hired in the last 3 years based on the current date
SELECT *,CONVERT(DATE,GETDATE()) AS Current_Dates,DATEADD(YEAR,-3,CONVERT(DATE,GETDATE())) FROM Employees WHERE Hire_Date >= DATEADD(YEAR,-3,CONVERT(DATE,GETDATE())) ORDER BY Hire_Date
---7.	Display employee names and calculate the number of years each employee has worked in the company based on Hire_Date
;with cte as(
SELECT 
emp_name,
Hire_Date,
CONVERT(DATE,GETDATE()) AS Present_Date,
DATEDIFF(YEAR,Hire_Date,CONVERT(DATE,GETDATE())) AS Total_years ,
CASE WHEN DATEADD(YEAR,DATEDIFF(YEAR,Hire_Date,CONVERT(DATE,GETDATE())),Hire_Date) > CONVERT(DATE,GETDATE()) THEN 1 ELSE 0 END AS new_years
FROM Employees
)
SELECT *,(Total_years - new_years) AS Total_years
FROM cte 
ORDER BY 1
---8.	Find all orders placed during June 2026
SELECT * FROM orders WHERE YEAR(order_date) = '2026' AND MONTH(order_date) = '06' ORDER BY order_date
---9.	Display each order along with its order date and the last day of the month in which the order was placed
SELECT order_id,order_date,EOMONTH(order_date) AS Last_order_date FROM orders ORDER BY 1
---10.	Display employee names and their hire dates, and calculate the number of days between their hire date and the current date
SELECT emp_name,Hire_Date,CONVERT(DATE,GETDATE()) AS Present_Date,DATEDIFF(DAY,Hire_Date,CONVERT(DATE,GETDATE())) AS Total_days FROM Employees ORDER BY 1
---11.	Find employees who joined the company within the last 90 days
SELECT * FROM Employees WHERE Hire_Date >= DATEADD(DAY,-90,CONVERT(DATE,GETDATE())) ORDER BY 1
---12.	Identify employees whose birthdays fall in the current month, irrespective of their birth year
SELECT emp_name,birth_date,CONVERT(DATE,GETDATE()) AS Present_Date FROM Employees WHERE MONTH(birth_date) = MONTH(GETDATE()) ORDER BY 1
---13.	Find customers who placed orders during the month of July 2026
SELECT c.customer_id, c.customer_name, c.city
FROM customers c
INNER JOIN orders o
ON   c.customer_id = o.customer_id
WHERE YEAR(o.order_date) = '2026' AND MONTH(o.order_date) = '07'
GROUP BY c.customer_id, c.customer_name, c.city
ORDER BY 1,2,3
---14.	Generate a monthly order report displaying the order month, order year, and total number of days in each order's month
SELECT 
YEAR(order_date) AS order_year, 
MONTH(order_date) AS Order_Month,
MAX(DAY(EOMONTH(order_date)))   AS Total_days
FROM orders
GROUP BY 
YEAR(order_date), 
MONTH(order_date)
ORDER BY 1,2 
---15.	Identify employees who have completed 1, 2, 3, or more years of service as of the current date, displaying their employee name, hire date, and completed years of service
;with cte as(
SELECT 
emp_name					,
Hire_Date					,
DATEDIFF(YEAR,Hire_Date,CONVERT(DATE,GETDATE())) AS Years,
CASE WHEN DATEADD(YEAR,DATEDIFF(YEAR,Hire_Date,CONVERT(DATE,GETDATE())),Hire_Date) > CONVERT(DATE,GETDATE()) THEN 1 ELSE 0 END AS new_year
FROM Employees
)
SELECT *,(Years - new_year) AS Actual_years_of_service
FROM cte