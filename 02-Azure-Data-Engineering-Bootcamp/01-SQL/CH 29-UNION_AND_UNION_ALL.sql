-----------------------------------------------UNION AND UNION ALL--------------------------------------------------------------------------------
---1.	Write a query using UNION to combine all employee names and customer names into a single column named Name 
SELECT emp_name AS Name FROM Employees 
UNION
SELECT customer_name AS Name FROM customers
ORDER BY 1
---2.	Write a query using UNION ALL to combine all employee names and customer names. Retain duplicate names if any
SELECT emp_name		 AS Name FROM Employees
UNION ALL
SELECT customer_name AS Name FROM customers
ORDER BY 1
---3.	Write a query using UNION to display all unique cities from the Employees and Customers tables
SELECT city AS City FROM Employees
UNION
SELECT city AS City FROM customers
ORDER BY 1
---4.	Write a query using UNION ALL to display cities from Employees and Customers, including duplicate city names.
SELECT city AS City FROM Employees
UNION ALL
SELECT city AS City FROM customers
ORDER BY 1
---5.	Write a query using UNION to combine employee department names with department names from the Departments table. Display only unique department names
SELECT department AS Department_Name FROM Employees
UNION
SELECT dept_name AS Department_Name FROM Departments
ORDER BY 1
---6.  Write a query using UNION ALL to combine employee IDs from Employees and customer IDs from Customers into a single column named ID
SELECT emp_id AS ID FROM Employees
UNION ALL
SELECT customer_id as ID FROM customers
ORDER BY 1
---7. Write a query using UNION to display a consolidated list of all cities from Employees and Customers, sorted alphabetically
SELECT city AS City FROM Employees
UNION 
SELECT city AS City FROM customers
ORDER BY 1
---8.	HR wants a consolidated list of all active and inactive employee names from the Employees table along with all customer names. Use UNION to eliminate duplicate names
SELECT emp_name AS Name FROM Employees WHERE status = 'Active'
UNION
SELECT emp_name AS Name FROM Employees WHERE status = 'Inactive'
UNION
SELECT customer_name AS Name FROM customers
ORDER BY 1
---9.	A company wants to generate a master list of all cities where employees and customers are located. Use UNION ALL to retain all records and identify repeated city entries
SELECT city AS City_Name FROM Employees
UNION ALL
SELECT city AS City_Name FROM customers
ORDER BY 1 
---10.	Generate a consolidated list of employee names and customer names with an additional column named Source indicating whether each record comes from Employees or Customers. Use UNION ALL
SELECT emp_name AS Source FROM Employees
UNION ALL
SELECT customer_name AS Source FROM customers
ORDER BY 1