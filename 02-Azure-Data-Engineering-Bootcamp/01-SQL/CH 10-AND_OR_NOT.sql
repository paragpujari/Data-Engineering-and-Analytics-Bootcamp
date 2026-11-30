--------------------------------------------------------AND OR NOT------------------------------------------------------------------------------
/*
	AND ----->	It returns true if both the conditions are true 

	OR	----->	It returns true if any of the conditions are true

	NOT	----->	It reverses the value of the expression.

*/
--------------------------------------------------------Coding Interview Questions--------------------------------------------------------------
---1.	Retrieve employees who belong to the IT department AND have a salary greater than 120000
SELECT * FROM Employees WHERE (department = 'IT') AND (salary > 120000) ORDER BY salary
---2.	Retrieve employees who work in Delhi OR Mumbai
SELECT * FROM Employees WHERE (city = 'Delhi') OR (city = 'Mumbai') ORDER BY salary
---3.	Retrieve employees who are NOT Active
SELECT * FROM Employees WHERE NOT status = 'Active' ORDER BY salary
---4.	Retrieve employees whose department is HR AND whose city is Pune
SELECT * FROM Employees WHERE (department = 'HR') AND (city = 'Pune') ORDER BY salary
---5.	Retrieve customers who belong to Bangalore OR Hyderabad
SELECT * FROM customers WHERE city IN ('Bangalore') OR city IN ('Hyderabad')
---6.	Retrieve products whose category is Electronics AND price is greater than 10000
SELECT * FROM  products WHERE category = 'Electronics' AND price > 10000 ORDER BY price
---7.	Retrieve orders where the order amount is greater than 2000 AND the order date is in June 2026
SELECT * FROM orders WHERE (order_amount > 2000) AND (order_date BETWEEN '2026-06-01' AND '2026-06-30') ORDER BY order_date, order_amount
---8.	Retrieve employees who are NOT from Delhi
SELECT * FROM Employees WHERE NOT city = 'Delhi' ORDER BY salary
---9.	Retrieve payments where payment mode is UPI AND payment status is Success
SELECT * FROM Payments1 WHERE (payment_mode = 'UPI') AND (payment_status = 'Success')
---10.	Retrieve products whose category is NOT Furniture
SELECT * FROM products WHERE NOT category = 'Furniture' ORDER BY price