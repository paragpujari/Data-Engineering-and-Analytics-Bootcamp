---------------------------------------------ORDER BY--------------------------------------------------------------------------------------
---1.	Write an SQL query to display all employees sorted by their salary in ascending order
SELECT * FROM Employees ORDER BY salary ASC
---2.	Write an SQL query to display all employees sorted by their salary in descending order
SELECT * FROM Employees ORDER BY salary DESC
---3.	Write an SQL query to display employee details sorted alphabetically by emp_name in ascending order
SELECT * FROM Employees ORDER BY emp_name ASC
---4.	
/*
Write an SQL query to sort employees by:
- department in ascending order.
- salary in descending order within each department.
*/
SELECT * FROM Employees ORDER BY department ASC,salary DESC
---5.	Write an SQL query to display all employees sorted by their Hire_Date in descending order
SELECT * FROM Employees ORDER BY Hire_Date DESC
---6.	
/*
Write an SQL query to sort all customers by:
- city in ascending order.
- customer_name in descending order within each city.
*/
SELECT * FROM customers ORDER BY city ASC, customer_name DESC
---7.	
/*
Write an SQL query to display all products sorted by:
- category in ascending order.
- price in descending order within each category.
*/
SELECT * FROM products ORDER BY category ASC,price DESC
---8.	The business team wants to see the latest orders first.Write an SQL query to display all records from the Orders table sorted by order_date in descending order.
SELECT * FROM Orders ORDER BY order_date DESC
---9.	
/*
The HR team wants to analyse employee salaries.

Write an SQL query to sort employees by:
- department in ascending order.
- Highest salary first within each department.
- Employee name alphabetically when salaries are equal.
*/
SELECT * FROM Employees ORDER BY department ASC,salary DESC, emp_name ASC
---10.	
/*
The finance team wants to review payment records.

Write an SQL query to display all records from the Payments1 table sorted by:
- payment_status in ascending order.
- payment_mode in ascending order.
- payment_id in descending order.
*/
SELECT * FROM Payments1 ORDER BY payment_status ASC, payment_mode ASC,payment_id DESC