-------------------------------------------------------ORDER BY-------------------------------------------------------------------------------------
---1.	Write a SQL query to display all employees sorted by their salary in ascending order
SELECT * FROM Employees ORDER BY salary ASC
---2.	Write a SQL query to display all employees sorted by their salary in descending order
SELECT * FROM Employees ORDER BY salary DESC
---3.	Write a SQL query to display all customers sorted alphabetically by their customer name
SELECT * FROM customers ORDER BY customer_name ASC
---4.	Write a SQL query to display all employees sorted first by department in ascending order and then by salary in descending order
SELECT * FROM Employees ORDER BY department ASC,salary DESC
---5.	Write a SQL query to display all employees sorted first by city in ascending order and then by employee name in ascending order
SELECT * FROM Employees ORDER BY city ASC, emp_name ASC
---6.	Write a SQL query to display all products sorted first by category in ascending order and then by price in descending order
SELECT * FROM products ORDER BY category ASC, price DESC
---7.	Write a SQL query to display all orders sorted first by customer ID in ascending order and then by order amount in descending order
SELECT * FROM orders ORDER BY customer_id ASC,order_amount DESC
---8.	Write a SQL query to display all employees sorted by salary in descending order, placing employees with NULL salaries at the end
;with cte as(
SELECT *,CASE WHEN salary IS NULL THEN 0 ELSE 1 END AS new_salary FROM Employees
)
SELECT * FROM cte ORDER BY salary DESC, new_salary DESC
---9.	Write a SQL query to display all employees in descending order of salary. If two employees have the same salary, sort them alphabetically by employee name
SELECT * FROM Employees ORDER BY salary DESC, emp_name ASC
---10.	Write a SQL query to display all orders sorted first by order date in descending order (latest orders first) and then by order amount in descending order
SELECT * FROM orders ORDER BY order_date DESC, order_amount DESC

--------------------------------------------Company Oriented Preparation--------------------------------------------------------------------------
---1. Write a SQL query to retrieve all employees from the Employees table and display them in ascending order of their salary
SELECT * FROM Employees ORDER BY salary ASC
---2. Write a SQL query to retrieve all employees and display them in descending order of their Hire_Date, showing the most recently hired employees first
SELECT * FROM Employees ORDER BY Hire_Date DESC
---3. Write a SQL query to retrieve all customers and display them in alphabetical order of their customer_name
SELECT * FROM customers ORDER BY customer_name ASC
---4. Write a SQL query to retrieve all employees and sort them first by department in ascending order and then by salary in descending order within each department
SELECT * FROM Employees ORDER BY department ASC, salary DESC
---5. Write a SQL query to retrieve all orders and sort them first by customer_id in ascending order and then by order_amount in descending order
SELECT * FROM orders ORDER BY customer_id ASC,order_amount DESC
---6. Write a SQL query to retrieve all products and sort them first by category in ascending order and then by price in descending order within each category
SELECT * FROM products ORDER BY category ASC, price DESC
---7. Write a SQL query to retrieve all employees and sort them by salary in descending order, ensuring that employees with NULL salaries appear at the end
;with cte as(
SELECT *,CASE WHEN salary IS NULL THEN 0 ELSE 1 END AS salary_no FROM Employees
)
SELECT * FROM cte
ORDER BY salary DESC, salary_no DESC
---8. 
/*
Write a SQL query to retrieve all employees and sort them using the following priority:
- Employees with status 'Active' should appear first.
- Within each status, employees should be sorted by salary in descending order.
- Employees with the same salary should be sorted alphabetically by emp_name
*/
SELECT * FROM Employees ORDER BY status ASC,salary DESC,emp_name ASC
---9.
/*
An e-commerce company wants to review its customer orders.

Write a SQL query to retrieve all records from the Orders table and arrange them using the following priorities:
- Display the most recent orders first based on order_date.
- For orders placed on the same date, display the highest order_amount first.
- If both values are identical, sort by customer_id in ascending order
*/
SELECT * FROM orders ORDER BY order_date DESC, order_amount DESC,customer_id ASC
---10.
/*
	A payment company wants to review payment transactions based on their business priority.

Write a SQL query to retrieve all records from the Payments1 table and arrange them using the following priorities:
- Failed payments should appear first.
- Pending payments should appear second.
- Successful payments should appear last.
- Within each payment status, arrange records by payment_id in descending order
*/
;with cte as(
SELECT *, CASE WHEN payment_status = 'Failed'  THEN 1
			   WHEN payment_status = 'Pending' THEN 2
			                                   ELSE 3
											   END AS Payment_status_no
											   FROM Payments1 
)
SELECT * FROM cte
ORDER BY Payment_status_no ASC,payment_id DESC
											   