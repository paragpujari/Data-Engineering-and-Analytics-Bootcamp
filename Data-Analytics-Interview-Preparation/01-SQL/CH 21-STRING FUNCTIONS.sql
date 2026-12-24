------------------------------------------------STRING FUNCTIONS------------------------------------------------------------------------------

-------------------------------------------------------------
/*
				BASIC LEVEL INTERVIEW QUESTIONS
*/
--------------------------------------------------------------
---1.	Display employee names in uppercase using UPPER()
SELECT UPPER(emp_name) AS Upper_emp_names FROM Employees ORDER BY 1
---2.	Display employee names in lowercase using LOWER()
SELECT LOWER(emp_name) AS Lower_emp_names FROM Employees ORDER BY 1
---3.	Display the first three characters of every employee name using LEFT()
SELECT LEFT(emp_name,3) AS first_three_characters FROM Employees ORDER BY 1
---4.	Display the last three characters of every employee name using RIGHT()
SELECT RIGHT(emp_name,3) AS Last_three_characters FROM Employees ORDER BY 1
---5.	Extract the first five characters from each employee email using SUBSTRING()
SELECT SUBSTRING(email,1,5) AS extracted_email FROM Employees WHERE email IS NOT NULL
---6.	Display the length of each employee name using LEN()
SELECT LEN(emp_name) AS Length FROM Employees
---7.	Remove leading and trailing spaces from employee names using TRIM()
SELECT TRIM(emp_name) AS Trimmed_emp_names FROM Employees
---8.	Replace the @example.com domain with @company.com in employee email addresses using REPLACE()
SELECT email AS Original_email, REPLACE(email,'@example.com','@company.com') as Replaced_email
FROM Employees WHERE email IS NOT NULL
---9.	Display employee names by combining emp_name and department using CONCAT()
SELECT CONCAT(emp_name,' ',department) as new_employee_name FROM Employees
---10.	Display the first character of each customer's name using LEFT()
SELECT LEFT(customer_name,1) AS First_letter_character FROM customers

-------------------------------------------------------------
/*
				INTERMEDIATE LEVEL INTERVIEW QUESTIONS
*/
--------------------------------------------------------------
---11.	Extract the username (the portion before @) from every employee email address using CHARINDEX() and SUBSTRING()
SELECT email,SUBSTRING(email,1,CHARINDEX('@',email)-1) as username FROM Employees WHERE email IS NOT NULL
---12.	Extract the domain name (the portion after @) from every employee email address
SELECT email,SUBSTRING(email,CHARINDEX('@',email)+1,LEN(email)) as domain FROM Employees WHERE email IS NOT NULL
---13.	Display employee names in the following format using CONCAT(): Amit works in IT department
SELECT CONCAT(emp_name,' ','works in',' ',department,' ','department') as new_text FROM Employees WHERE emp_name IS NOT NULL
---14.	Replace all occurrences of the letter a with @ in employee names using REPLACE()
SELECT emp_name,REPLACE(emp_name,'a','@') as new_emp_names FROM Employees
---15.	Display employee names with the first character in uppercase and the remaining characters in lowercase
SELECT CONCAT(UPPER(LEFT(emp_name,1)),'',LOWER(SUBSTRING(emp_name,2,LEN(emp_name)))) AS Full_name FROM Employees WHERE emp_name IS NOT NULL
---16.	Extract the first name from customer_name when the column contains multiple words, using string functions
SELECT SUBSTRING('Parag Pujari',1,CHARINDEX(' ','Parag Pujari')-1) as new_text FROM Customers ---I do not have any full name text in customers, so taken a sample example 'Parag Pujari'
---17.	Reverse every employee name using REVERSE()
SELECT emp_name,REVERSE(emp_name)  as reversed_emp_name FROM Employees WHERE emp_name IS NOT NULL
---18.	Display employee names after removing all occurrences of the letter a using REPLACE()
SELECT emp_name,REPLACE(emp_name,'a','') as new_emp_name FROM Employees WHERE emp_name IS NOT NULL
---19.	Extract the last four characters of each product name using RIGHT()
SELECT product_name,RIGHT(product_name,4) as new_product_name FROM products WHERE product_name IS NOT NULL
---20.	Display employee names padded with * on the left until each resulting string contains 10 characters using REPLICATE() and LEN()
SELECT 
emp_name											,
LEN(emp_name) as length								,
CONCAT(REPLICATE('*',10-LEN(emp_name)),emp_name) AS Replaced_name
FROM Employees 
WHERE emp_name IS NOT NULL
ORDER BY 1
-------------------------------------------------------------
/*
				ANALYTICAL LEVEL INTERVIEW QUESTIONS
*/
--------------------------------------------------------------
---21.  Extract the first name and last name separately from employee names wherever the name contains multiple words, using string functions
SELECT emp_name,SUBSTRING(emp_name,1,CHARINDEX(' ',emp_name)-1) as first_name, SUBSTRING(emp_name,CHARINDEX(' ',emp_name)+1,LEN(emp_name)) as last_name FROM Employees WHERE emp_name IS NOT NULL
--SELECT 'Parag Pujari',SUBSTRING('Parag Pujari',1,CHARINDEX(' ','Parag Pujari')-1) as first_name, SUBSTRING('Parag Pujari',CHARINDEX(' ','Parag Pujari')+1,LEN('Parag Pujari')) as last_name FROM Employees WHERE emp_name IS NOT NULL

---22.	Identify the position of the @ symbol in every employee email address using CHARINDEX()
SELECT email,CHARINDEX('@',email) as email_index_position FROM Employees WHERE email IS NOT NULL

---23.	Extract the domain extension from employee email addresses (such as com) using CHARINDEX() and SUBSTRING()
SELECT email, SUBSTRING(email,CHARINDEX('.com',email)+1,LEN(email)) as domain_extension FROM Employees WHERE email IS NOT NULL

---24.  Display employee names after removing vowels (a, e, i, o, u) using nested REPLACE() functions.
SELECT emp_name, REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(emp_name,'a',''),'e',''),'i',''),'o',''),'u','') as new_name FROM Employees WHERE emp_name IS NOT NULL

---25.  Display employee names in reverse order and compare their reversed representation with the original name using string functions
SELECT emp_name,REVERSE(emp_name) AS Reversed_emp_name FROM Employees WHERE emp_name IS NOT NULL

---26. Extract the middle portion of each product name by removing its first and last characters using SUBSTRING() and LEN()
SELECT SUBSTRING(product_name,2,LEN(product_name)-2) as extracted_product FROM products WHERE product_name IS NOT NULL

---27.  Display customer names with spaces replaced by underscores using REPLACE()
SELECT customer_name,REPLACE(customer_name,' ','_') as new_customer_names FROM customers WHERE customer_name IS NOT NULL

---28.	Find the employees whose names start and end with the same character using LEFT() and RIGHT()
SELECT * FROM Employees WHERE LEFT(emp_name,1) = RIGHT(emp_name,1)

---29.  Display employee email addresses after replacing their existing domain with company.in, preserving the username
SELECT email, REPLACE(email,SUBSTRING(email,CHARINDEX('@',email)+1,LEN(email)),'company.in') as domain FROM Employees WHERE email IS NOT NULL

---30.	Format employee names into a fixed-width 15-character string by adding - characters to the right using REPLICATE(), LEN(), and CONCAT()
SELECT emp_name,  CASE WHEN LEN(emp_name)	< 15
					   THEN CONCAT(emp_name,REPLICATE('-',15-LEN(emp_name)))
					   ELSE emp_name
					   END AS formatted_emp_name
					   FROM Employees WHERE emp_name IS NOT NULL

-------------------------------------------------------------
/*
				Company-Asked / Scenario-Based Questions
*/
--------------------------------------------------------------
---31.	Convert all employee email addresses to lowercase and replace the existing domain with company.com
SELECT email, REPLACE(email,SUBSTRING(email,CHARINDEX('@',LOWER(email))+1,LEN(email)),'company.com') as new_mail  FROM Employees WHERE email IS NOT NULL

---32.	Convert employee names into proper case, where the first character is uppercase and the remaining characters are lowercase
SELECT CONCAT(LEFT(emp_name,1),'',SUBSTRING(emp_name,2,LEN(emp_name))) AS Employee_name FROM Employees WHERE emp_name IS NOT NULL

---33.	Data Masking: Mask employee email addresses by displaying only the first three characters of the username and replacing the remaining username characters with *. Preserve the domain
SELECT 
email																																		,
LEFT(email,3)																																,
REPLICATE('*',CHARINDEX('@',email)-4)																										,
SUBSTRING(email,CHARINDEX('@',email)+1,LEN(email))																							,
CONCAT(LEFT(email,3),REPLICATE('*',CHARINDEX('@',email)-4),SUBSTRING(email,CHARINDEX('@',email)+1,LEN(email)))   AS Masked_email
FROM Employees 
WHERE email  IS NOT NULL

---34. Phone Number Masking: Assume a new column phone_number exists in Employees. Display only the last four digits and replace all preceding digits with *
SELECT '7978304194' AS Mobile,CONCAT(REPLICATE('*',LEN('7978304194')-4),RIGHT('7978304194',4)) AS Masked_phone FROM Employees

---35. Username Generation: Generate usernames from employee names by converting them to lowercase and replacing spaces with underscores
SELECT REPLACE(LOWER(emp_name),' ','_') AS username FROM Employees WHERE emp_name IS NOT NULL ORDER BY 1 ASC;

---36. Duplicate Character Removal: Remove consecutive duplicate characters from a given string using string manipulation functions.
SELECT emp_name FROM Employees WHERE emp_name IS NOT NULL ORDER BY 1

---37.	Identify employee names that are palindromes using REVERSE()
SELECT * FROM Employees WHERE emp_name IS NOT NULL AND emp_name = REVERSE(emp_name)

---38.	Identify employee email addresses containing the @ symbol using CHARINDEX()
SELECT email,CHARINDEX('@',email) AS email_index_position FROM Employees WHERE email IS NOT NULL

---39.	Convert product names to uppercase, remove leading/trailing spaces, and replace internal spaces with hyphens
SELECT REPLACE(TRIM(UPPER(product_name)),' ','-') AS new_product_name FROM products WHERE product_name IS NOT NULL

---40. Dynamic String Extraction: Given a string in the format EMP-101-IT-HYDERABAD, extract each individual section using CHARINDEX() and SUBSTRING()
SELECT SUBSTRING('EMP-101-IT-HYDERABAD',1,CHARINDEX('-','EMP-101-IT-HYDERABAD')-1)										 AS text1,
       SUBSTRING('EMP-101-IT-HYDERABAD',CHARINDEX('-','EMP-101-IT-HYDERABAD')+1,CHARINDEX('-','EMP-101-IT-HYDERABAD')-1) AS text2,
	   SUBSTRING('EMP-101-IT-HYDERABAD',CHARINDEX('1-','EMP-101-IT-HYDERABAD')+2,CHARINDEX('-','EMP-101-IT-HYDERABAD')-2)AS text3,
	   SUBSTRING('EMP-101-IT-HYDERABAD',CHARINDEX('T-','EMP-101-IT-HYDERABAD')+2) AS text4