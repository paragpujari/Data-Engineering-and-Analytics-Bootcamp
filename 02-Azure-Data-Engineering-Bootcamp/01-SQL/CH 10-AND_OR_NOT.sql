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
---11.	Retrieve employees who belong to IT OR HR AND have a salary greater than 60000.	
SELECT * FROM Employees WHERE (department = 'IT' OR department = 'HR') AND salary > 60000 ORDER BY salary
---12.	Retrieve employees who are Active AND belong to either Delhi OR Bangalore.	
SELECT * FROM Employees WHERE (status = 'Active') AND (city = 'Delhi' OR city = 'Bangalore')
---13.	Retrieve employees who are NOT from Mumbai AND have a salary greater than 70000.	
SELECT * FROM Employees WHERE (NOT city = 'Mumbai') AND (salary > 70000) ORDER BY salary
---14.	Retrieve employees who belong to Finance OR Marketing AND are Inactive.	
SELECT * FROM Employees WHERE (department = 'Finance' OR department = 'Marketing') AND status = 'Inactive' ORDER BY salary
---15.	Retrieve orders where the order amount is greater than 1000 AND less than 3000.
SELECT * FROM orders WHERE (order_amount > 1000 AND order_amount < 3000) ORDER BY order_amount
---16.	An HR team wants to identify employees eligible for a salary review. Retrieve employees who are Active AND have a salary greater than 100000 AND belong to IT.	
SELECT * FROM Employees WHERE (status = 'Active' AND salary > 100000 AND department = 'IT') ORDER BY salary
---17.	A company wants to identify employees for relocation. Retrieve employees who are NOT from Hyderabad AND belong to either IT OR Finance.	
SELECT * FROM Employees WHERE NOT city = 'Hyderabad' AND (department = 'IT' OR department = 'Finance') ORDER BY salary
---18.	The finance team wants to identify suspicious transactions. Retrieve orders where the order amount is less than 0 OR greater than 4000.	
SELECT * FROM orders WHERE (order_amount < 0 OR order_amount > 4000) order by order_amount
---19.	An e-commerce company wants to identify high-value orders. Retrieve orders where the order amount is greater than 2000 AND the order date falls in July OR September 2026.	
SELECT * FROM orders WHERE (order_amount > 2000) AND ((order_date BETWEEN '2026-07-01' AND '2026-07-31') OR (order_date BETWEEN '2026-09-01' AND '2026-09-30')) ORDER BY order_date
---20.	The payment team wants to identify payments requiring attention. Retrieve payments where the payment status is Pending OR Failed.
SELECT * FROM Payments1 WHERE payment_status = 'Pending' OR payment_status = 'Failed'