--------------------------------------------------------LIKE Operators---------------------------------------------------------------------------------
---1.	Write an SQL query to retrieve all employees whose emp_name starts with the letter 'A'
SELECT * FROM Employees WHERE emp_name LIKE 'A%' ORDER BY emp_name
---2.	Write an SQL query to display employees whose emp_name ends with the letter 'a'
SELECT * FROM Employees WHERE emp_name LIKE '%a' ORDER BY emp_name
---3.	Write an SQL query to retrieve customers whose customer_name contains the substring 'an' anywhere in the name
SELECT * FROM customers WHERE customer_name LIKE '%an%' ORDER BY customer_name
---4.	Write an SQL query to retrieve employees whose email addresses end with '@example.com'
SELECT * FROM Employees WHERE email LIKE '%@example.com' ORDER BY email
---5.	Write an SQL query to display employees whose names have 'a' as the second character
SELECT * FROM Employees WHERE emp_name LIKE '_a%' ORDER BY emp_name
---6.	Write an SQL query to retrieve products whose product_name starts with 'S' and ends with 'e'
SELECT * FROM products WHERE product_name LIKE 'S%e' ORDER BY product_name
---7.	Write an SQL query to retrieve customers whose names contain exactly 5 characters
SELECT * FROM customers WHERE customer_name LIKE '_____' ORDER BY customer_name
---8.	
/*
Your company wants to identify employees using Gmail accounts for an email-domain audit.

Write an SQL query to retrieve employees whose email addresses end with '@gmail.com'.
*/
SELECT * FROM Employees WHERE email LIKE '%@gmail.com' ORDER BY email
---9.	
/*
An e-commerce application provides a customer search feature. Users can search customers whose names contain 'ar' anywhere in their names.

Write an SQL query to retrieve matching customer records.
*/
SELECT * FROM customers WHERE customer_name LIKE '%ar%' ORDER BY customer_name
---10.
/*
	The finance team wants to identify payment records where the payment_mode starts with 'C'.

	Write an SQL query to retrieve the matching records from the Payments1 table.
*/
SELECT * FROM Payments1 WHERE payment_mode LIKE 'C%' ORDER BY payment_mode