---------------------------------------------------------------ORDER BY-----------------------------------------------------------------------------------------
---1.	Display all employees sorted by salary in ascending order
SELECT * FROM Employees ORDER BY salary ASC
---2.	Retrieve all employees sorted by hire date from newest to oldest
SELECT * FROM Employees ORDER BY Hire_Date DESC
---3.	Display all products sorted by price in descending order
SELECT * FROM products ORDER BY price DESC
---4.	Retrieve all customers sorted alphabetically by customer name
SELECT * FROM customers ORDER BY customer_name ASC
---5.	Sort employees first by department alphabetically and then by salary in descending order
SELECT * FROM Employees ORDER BY department ASC, salary DESC
---6.	Display orders sorted by order date in descending order and order amount in ascending order
SELECT * FROM orders ORDER BY order_date DESC, order_amount ASC
---7.	Sort employees by city alphabetically and then by employee name alphabetically
SELECT * FROM Employees ORDER BY city ASC, emp_name ASC
---8.	Retrieve products sorted first by category alphabetically and then by price from highest to lowest
SELECT * FROM products ORDER BY category ASC, price DESC
---9.	Display all employees with NULL salaries appearing last, followed by employees sorted by salary in descending order
;with cte as(
SELECT *,CASE WHEN salary IS NULL THEN 1 ELSE 0 END AS salary1
FROM Employees
)
SELECT * FROM cte ORDER BY salary1 ASC,salary DESC
---10.	Sort payment records by payment status in the following priority: Failed, Pending, Success. Within each status, sort by payment ID in ascending order
SELECT * FROM Payments1
ORDER BY
CASE WHEN payment_status = 'Failed'	 THEN 1
	 WHEN payment_status = 'Pending' THEN 2
	 WHEN payment_status = 'Success' THEN 3
	 END,
payment_id ASC
