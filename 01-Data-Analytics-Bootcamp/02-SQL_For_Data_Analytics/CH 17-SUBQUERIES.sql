-----------------------------------------------------Subqueries--------------------------------------------------------------------------------------------------
---1.	Write a SQL query to find employees whose salary is greater than the average salary of all employees
SELECT emp_id,emp_name,department,salary FROM Employees WHERE salary >(
SELECT AVG(salary) AS Average_salary FROM Employees
)ORDER BY salary
---2.	Write a SQL query using a subquery to find the second-highest distinct salary from the Employees table
SELECT MAX(salary) AS Second_highest_distinct_salary FROM Employees WHERE salary <(
SELECT MAX(salary) AS Highest_distinct_salary FROM Employees
)
---3.	Write a SQL query to find all employees who belong to the IT department using a subquery on the Departments table
SELECT emp_id,emp_name,department,salary FROM Employees
WHERE department IN (
SELECT dept_name FROM Departments WHERE dept_name = 'IT'
)ORDER BY salary
---4.	Write a SQL query to find employees whose salary is greater than the average salary of their respective departments
;with cte1 as(
SELECT * FROM Employees
),cte2 as(
SELECT department,AVG(salary) AS Average_salary
FROM Employees
WHERE department IS NOT NULL
GROUP BY department
)
SELECT a.emp_name,a.department,a.salary
FROM cte1 a
INNER JOIN cte2 b
ON   a.department = b.department
WHERE a.salary > b.Average_salary

---5.	Write a SQL query to retrieve customers who have placed at least one order using a subquery.
;with cte1 as(
SELECT * FROM customers
),cte2 as(
SELECT customer_id,COUNT(1) AS Total_orders 
FROM orders
GROUP BY customer_id
HAVING COUNT(1) >= 1
)
SELECT a.customer_id, a.customer_name,a.city
FROM cte1 a
INNER JOIN cte2 b
ON   a.customer_id = b.customer_id

SELECT customer_id,customer_name,city
FROM customers WHERE customer_id IN(
SELECT customer_id FROM orders
)

---6.	Write a SQL query to identify departments that do not have any employees assigned to them
SELECT d.dept_id,d.dept_name AS Department FROM 
Departments d
WHERE NOT EXISTS(
SELECT * 
FROM Employees e
WHERE e.department = d.dept_name
)

---7.	Write a SQL query to retrieve products whose price is greater than the average price of all products
SELECT product_id,product_name,category,price
FROM products WHERE price > (
SELECT AVG(price) AS Average_price FROM products
)ORDER BY price

---8.	A company wants to identify high-value customers.Write a SQL query to find customers whose total order amount is greater than the average total order amount per customer

SELECT customer_id,SUM(order_amount) AS Total_order_amount
FROM orders
GROUP BY customer_id
HAVING SUM(order_amount) > (
SELECT AVG(Total_order_amount) AS Average_total_order_amount FROM(
SELECT customer_id,SUM(order_amount) AS Total_order_amount
FROM orders
GROUP BY customer_id
)a
);

---9.  The HR team wants to identify the highest-paid employee in every department. Write a SQL query using a subquery to retrieve employees who earn the maximum salary in their respective departments. Display: emp_id, emp_name, department, salary.
;with cte1 as(
SELECT * FROM Employees
),cte2 as(
SELECT department,MAX(salary) as Highest_salary
FROM Employees
WHERE salary IS NOT NULL
GROUP BY department
)
SELECT a.emp_id,a.emp_name,a.department,a.salary
FROM
cte1 a
INNER JOIN cte2 b
ON  a.department = b.department
WHERE a.salary = b.Highest_salary
---10.	A business wants to identify customers who registered but have never purchased anything. Write a SQL query using a subquery to retrieve customers who do not have any matching records in the Orders table.
SELECT a.customer_id,a.customer_name,a.city
FROM customers a
WHERE NOT EXISTS(
SELECT 1
FROM orders o
WHERE a.customer_id = o.customer_id
)
ORDER BY 1