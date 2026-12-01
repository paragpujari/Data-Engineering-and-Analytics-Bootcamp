-------------------------------------------------------ORDER BY-----------------------------------------------------------------------------------
---1.	Retrieve all employees and display them in ascending order of their salary
SELECT * FROM Employees ORDER BY salary
---2.	Retrieve all employees and display them in descending order of their salary
SELECT * FROM Employees ORDER BY salary DESC
---3.	Retrieve all customers and arrange them alphabetically by customer name
SELECT * FROM customers ORDER BY customer_name
---4.	Retrieve all employees and sort them by department in ascending order
SELECT * FROM Employees ORDER BY department ASC
---5.	Retrieve employees by salary in descending order. If two employees have the same salary, sort them alphabetically by employee name
SELECT * FROM Employees ORDER BY salary DESC,emp_name ASC
---6.	Retrieve all orders and arrange them by order date from oldest to newest
SELECT * FROM orders ORDER BY order_date ASC
---7.	Retrieve all products and arrange them by price in descending order
SELECT * FROM products ORDER BY price DESC
---8.	The HR team wants to identify the highest-paid employees. Retrieve all employees and arrange them from highest salary to lowest salary
SELECT * FROM Employees ORDER BY salary DESC
---9.	The sales team wants to review the latest orders first. Retrieve all orders and arrange them by order date from newest to oldest
SELECT * FROM orders ORDER BY order_date DESC
---10.	
/*
An e-commerce company wants to display products category-wise. Sort products by:
- Category in ascending order.
- Price in descending order within each category
*/
SELECT * FROM products ORDER BY category ASC, price DESC