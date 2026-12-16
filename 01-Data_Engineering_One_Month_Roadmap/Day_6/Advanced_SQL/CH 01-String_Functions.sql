---------------------------------------------------------String Functions-------------------------------------------------------------------------------------
---1.	Retrieve all employee names from the Employees table in uppercase
SELECT UPPER(emp_name) AS Employee_Names FROM Employees ORDER BY 1
---2.	Display all customer names in lowercase
SELECT LOWER(customer_name) AS Customer_Names FROM customers ORDER BY 1
---3.	Retrieve employee names along with the number of characters in each employee name
SELECT emp_name,LEN(emp_name) AS Total_length FROM Employees ORDER BY 1
---4.	Extract the first three characters from each employee's department name
SELECT LEFT(department,3) AS Dept_name FROM Employees ORDER BY 1
---5.	Extract the last three characters from each customer's city name
SELECT RIGHT(city,3) AS customer_city_name FROM customers ORDER BY 1
---6.	Extract the first three characters of each employee's email address
SELECT LEFT(email,3) AS extracted_email FROM Employees ORDER BY 1
---7.	Find the position of the @ symbol in each employee's email address
SELECT email,CHARINDEX('@',email) as email_index FROM Employees ORDER BY 1
---8.	Replace all occurrences of the letter 'a' with '@' in customer names
SELECT customer_name,REPLACE(customer_name,'a','@') as new_customer_name FROM customers order by 1
---9.	Combine each employee's first name and department into a single column named Employee_Details, separated by a hyphen (-)
SELECT CONCAT(emp_name,'-',department) AS Employee_Details FROM Employees WHERE emp_name IS NOT NULL ORDER BY 1
---10.	Remove leading and trailing spaces from employee names and display the cleaned names
SELECT TRIM(emp_name) AS Cleaned_names FROM Employees ORDER BY 1
---11.	Extract the username portion (before @) from each employee's email address
SELECT email, SUBSTRING(email,1,CHARINDEX('@',email)-1) as username FROM Employees ORDER BY 1
---12.	Extract the domain portion (after @) from each employee's email address
SELECT email,SUBSTRING(email,CHARINDEX('@',email)+1,LEN(email)) AS domain FROM Employees ORDER BY 1
---13.	Display employee names in proper case, where the first character is uppercase and the remaining characters are lowercase
SELECT CONCAT(UPPER(SUBSTRING(emp_name,1,1)),LOWER(SUBSTRING(emp_name,2,LEN(emp_name)))) AS Proper_emp_names FROM Employees ORDER BY 1
---14.	Replace spaces in customer city names with underscores (_) to standardize city names for downstream systems
SELECT REPLACE(city,' ','_') as new_city FROM customers ORDER BY 1
---15.	
/*
Generate an employee code by combining:
- First three characters of the employee name in uppercase.
- Last three digits of the employee ID.
- Example format: AMI001.
*/
SELECT CONCAT(UPPER(LEFT(emp_name,3)),RIGHT(CONVERT(VARCHAR(10),emp_id),3)) AS Employee_code FROM Employees ORDER BY 1