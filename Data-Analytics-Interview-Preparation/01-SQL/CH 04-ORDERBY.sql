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