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

------------------------------------------------------Company Interview Preparation---------------------------------------------------------------------------------------------
---41. Display employee names after removing leading spaces using LTRIM()
SELECT LTRIM(emp_name) AS Emp_name FROM Employees ORDER BY 1
---42. Display employee names after removing trailing spaces using RTRIM()
SELECT RTRIM(emp_name) AS Emp_name FROM Employees ORDER BY 1
---43. Display the first two and last two characters of every product name in separate columns using LEFT() and RIGHT()
SELECT LEFT(TRIM(product_name),2) as First_Characters, RIGHT(TRIM(product_name),2) AS Last_Characters FROM products ORDER BY 1,2
---44. Display customer names in uppercase and their city names in lowercase in the same result using UPPER() and LOWER()
SELECT UPPER(TRIM(customer_name)) AS Upper_customer_names, LOWER(TRIM(city)) AS Lower_city_names FROM customers WHERE customer_name IS NOT NULL AND city IS NOT NULL ORDER BY 1,2
---45. Display each product name along with its character count, excluding leading and trailing spaces using TRIM() and LEN()
SELECT product_name, LEN(TRIM(product_name)) AS Product_length FROM products ORDER BY 1
---46. Extract the second part of an employee email address after the first dot (.) in the username using CHARINDEX() and SUBSTRING()
;with cte as(
SELECT email,CHARINDEX('.',email)+1 as firstchar,CHARINDEX('@',email) as lastchar 
FROM Employees WHERE email IS NOT NULL
),ctea as(
SELECT *,lastchar-firstchar as extracted_char FROM cte
)
SELECT *,SUBSTRING(email,firstchar,extracted_char) as extracted_username
FROM ctea
WHERE extracted_char > 0
---47. Extract the first three characters after the @ symbol in every employee email address using CHARINDEX() and SUBSTRING()
;with cte as(
SELECT email, CHARINDEX('@',email)+1 as firstchar,CHARINDEX('@',email)+4 as lastchar FROM Employees WHERE email IS NOT NULL
),ctea as(
SELECT *,lastchar-firstchar as extracted_num
FROM cte
)
SELECT *,SUBSTRING(email,firstchar,extracted_num) as extracted_email
from ctea
---48. Display customer names after replacing the letter e with 3 and the letter i with 1 using nested REPLACE() functions
SELECT customer_name, REPLACE(REPLACE(TRIM(customer_name),'e',3),'i',1) as customer_names FROM customers WHERE customer_name IS NOT NULL ORDER BY 1
---49. Generate a product code using the first three characters of the product name, followed by the product ID, using LEFT() and CONCAT()
SELECT TRIM(product_name), CONCAT(LEFT(TRIM(product_name),3),product_id) AS product_code FROM products WHERE product_name IS NOT NULL ORDER BY 1
---50. Display each employee name with its characters separated by a hyphen. For example, Amit should become A-m-i-t. Use string functions
WITH CTE AS
(
    SELECT emp_id, emp_name, 1 AS num
    FROM Employees
    WHERE emp_name IS NOT NULL

    UNION ALL

    SELECT emp_id, emp_name, num + 1
    FROM CTE
    WHERE num < LEN(emp_name)
)
SELECT emp_id, emp_name,
       STRING_AGG(SUBSTRING(emp_name, num, 1), '-')
       WITHIN GROUP (ORDER BY num) AS Separated_Name
FROM CTE
GROUP BY emp_id, emp_name
OPTION (MAXRECURSION 0);

---51. Identify customer names that contain the letter a more than once using string functions
;with cte as(
SELECT customer_name,REPLACE(TRIM(customer_name),'a','') as cust_names FROM customers WHERE customer_name IS NOT NULL
),ctea as(
SELECT *,LEN(customer_name) - LEN(cust_names) AS no_of_a_char
FROM cte
)
SELECT customer_name AS customer_names
FROM ctea 
WHERE no_of_a_char > 1
ORDER BY 1
---52. Identify product names that contain more than one word using CHARINDEX() and string functions.
;with cte as(
SELECT product_name,CHARINDEX(' ',product_name) as product_space_pos FROM products WHERE product_name IS NOT NULL 
)
SELECT product_name AS Products
FROM cte 
WHERE product_space_pos > 0
---53. Extract the file extension from product filenames stored in a string column, assuming values are in the format Laptop.xlsx, using CHARINDEX() and SUBSTRING()
;with cte as(
SELECT CHARINDEX('.','Laptop.xlsx') as first_pos,LEN('Laptop.xlsx') as last_pos
)
SELECT SUBSTRING('Laptop.xlsx',first_pos+1,(last_pos-first_pos)) as file_extension
FROM cte
---54. Display employee names after swapping the first and last characters using LEFT(), RIGHT(), SUBSTRING() and CONCAT()
;with cte as(
SELECT 
emp_name																	AS   [Employee Name]   ,
LEFT(TRIM(emp_name),1)														AS   [First Character] ,
RIGHT(TRIM(emp_name),1)														AS   [Last  Character] ,
CHARINDEX(LEFT(TRIM(emp_name),1) , emp_name COLLATE Latin1_General_CS_AS)	AS   [First Position]  ,
CHARINDEX(RIGHT(TRIM(emp_name),1), emp_name COLLATE Latin1_General_CS_AS)   AS   [Last  Position]
FROM Employees WHERE emp_name IS NOT NULL
),ctea as(
SELECT *,([Last  Position] - [First Position])-1 as extracted_pos
FROM cte
),cteaa as(
SELECT *,SUBSTRING([Employee Name],[First Position]+1,extracted_pos) as extracted_text
FROM ctea
)
SELECT *, CONCAT([Last  Character],extracted_text,[First Character]) AS emp_names
FROM cteaa
---55. Identify employee names that contain the same character consecutively, such as ll in a name, using string functions
SELECT emp_id, emp_name
FROM Employees 
WHERE emp_name IS NOT NULL
AND PATINDEX('%[(A-z)]\1%',emp_name) > 0
---56. Convert customer names to uppercase, remove unnecessary spaces and replace multiple internal spaces with a single space using string functions
SELECT 
customer_name													,
UPPER(REPLACE(TRIM(customer_name),'  ',' ')) as customer_names
FROM customers WHERE customer_name IS NOT NULL
ORDER BY 1
---57. Identify employee email addresses where the username portion contains an underscore (_) using CHARINDEX() and SUBSTRING()
;with cte as(
SELECT *,REPLACE(email,SUBSTRING(email,CHARINDEX('.',SUBSTRING(email,1,CHARINDEX('@',email))),1),'_') as new_email
FROM Employees WHERE email IS NOT NULL
),ctea as(
SELECT *,SUBSTRING(new_email,1,CHARINDEX('@',new_email)-1) as username
FROM cte
)
SELECT * FROM ctea 
WHERE CHARINDEX('_',username) > 0
---58. Mask customer names by displaying the first and last characters while replacing all characters in between with *
;with cte as(
SELECT 
customer_name																  AS  [Customer Name]       ,
LEFT(customer_name,1)														  AS  [First Char]			,
RIGHT(customer_name,1)														  AS  [Last  Char]			,
CHARINDEX(LEFT(customer_name,1),customer_name COLLATE Latin1_General_CS_AS)   AS  [First Position]		,
CHARINDEX(RIGHT(customer_name,1),customer_name COLLATE Latin1_General_CS_AS)  AS  [Last Position]
FROM customers WHERE customer_name IS NOT NULL 
),ctea as(
SELECT *,([Last Position] - [First Position])-1 AS Extracted_len
FROM cte
),cteaa as(
SELECT *, REPLICATE('*',Extracted_len) AS extracted_text
FROM ctea
)
SELECT
[Customer Name]																,
CONCAT([First Char],extracted_text,[Last  Char])   as masked_names
FROM cteaa
---59. Generate a transaction reference using the first three characters of the payment mode, the order ID and the payment status in uppercase using string functions
SELECT  UPPER(CONCAT(LEFT(TRIM(payment_mode),3),TRIM(CONVERT(VARCHAR(10),order_id)),TRIM(payment_status))) AS Payment_Reference
FROM Payments1 
WHERE payment_mode IS NOT NULL AND order_id IS NOT NULL AND payment_status IS NOT NULL
ORDER BY 1
---60. Standardize product names by converting them to lowercase, trimming spaces and replacing spaces with underscores
SELECT product_name, REPLACE(LOWER(TRIM(product_name)),' ','_') AS product_names
FROM products 
WHERE product_name IS NOT NULL 
ORDER BY 1



