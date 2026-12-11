---------------------------------------------------SQL_Coding_Questions---------------------------------------------------------------------
---1.	Retrieve employee names, department names, and salaries by joining the Employees and Departments tables using INNER JOIN
SELECT e.emp_name, d.dept_name, e.salary
FROM Employees e
INNER JOIN Departments d
ON   e.dept_id = d.dept_id
ORDER BY 1
---2.	Display all employees along with their department names, including employees who do not have a department assigned
SELECT e.*,d.dept_name AS department_name
FROM Employees e
LEFT JOIN Departments d
ON   e.dept_id = d.dept_id
---3. Find customers who have placed at least one order. Display customer ID, customer name, and order amount
SELECT c.customer_id ,c.customer_name,o.order_amount
FROM customers c
JOIN Orders    o
ON   c.customer_id = o.customer_id
ORDER BY 1
---4.	Find customers who have never placed any orders. Display their customer ID, customer name, and city
SELECT c.customer_id, c.customer_name, c.city, o.order_id, o.order_amount
FROM customers c
LEFT JOIN orders o
ON   c.customer_id = o.customer_id
WHERE o.customer_id IS NULL
ORDER BY 1
---5.	Retrieve employees whose salary is greater than the average salary of all employees
SELECT * FROM Employees WHERE salary > (SELECT AVG(salary) AS Average_salary FROM Employees) ORDER BY salary

----------------------------------------------SQL_Coding_Challenges----------------------------------------------------------------------------------------------
---1.	Find the employee(s) who receive the highest salary in each department

;with cte1 as(
SELECT department,MAX(salary) AS Highest_salary FROM Employees WHERE department IS NOT NULL GROUP BY department
),cte2 as(
SELECT * FROM Employees
),cte3 as(
SELECT ROW_NUMBER()OVER(PARTITION BY a.department ORDER BY a.Highest_salary) AS Rwn,a.department,a.Highest_salary,
b.emp_id,b.emp_name,b.city,b.salary,b.birth_date,b.Hire_Date,b.email,b.status,b.dept_id
FROM cte1 a
JOIN cte2 b
ON   a.department = b.department
)
SELECT department, emp_name,salary FROM cte3 WHERE rwn in (1)

SELECT e.department, e.emp_name,e.salary 
FROM Employees e
WHERE e.salary IN (
SELECT MAX(e1.salary) FROM Employees e1
WHERE e1.department = e.department
)
ORDER BY 1
---2.	Identify customers who have never placed an order
SELECT c.customer_id, c.customer_name, c.city
FROM customers c
LEFT JOIN orders o
ON   c.customer_id = o.customer_id
WHERE o.customer_id IS NULL
ORDER BY 1
---3.	Retrieve employees whose salaries are greater than the average salary of their respective departments
SELECT 
e.emp_id              ,
e.emp_name			  ,
e.department		  ,
e.salary	          ,
(
  SELECT AVG(e1.salary) 
  FROM Employees e1
  WHERE e.department = e1.department
)AS Average_salary_department
FROM Employees e 
WHERE e.salary > (
SELECT AVG(e1.salary)
FROM Employees e1
WHERE e.department = e1.department
)
---4.	Find customers who have placed orders and have successfully paid for every order they placed
SELECT 
c.customer_id                           ,
c.customer_name                         ,
COUNT(o.order_id) AS Total_orders       ,
COUNT(p.payment_status) AS Total_successful_orders
FROM customers c JOIN orders o ON c.customer_id = o.customer_id
				 JOIN Payments1 p ON o.order_id = p.order_id
WHERE p.payment_status = 'Success'
GROUP BY 
c.customer_id         ,
c.customer_name 
HAVING COUNT(o.order_id) >= 1
ORDER BY 1
---5.	Find the second-highest order amount for each customer who has placed at least two orders
;with cte1 as(
SELECT *,COUNT(order_id)OVER(PARTITION BY customer_id) AS Total_count FROM orders
),cte11 as(
SELECT *,DENSE_RANK()OVER(PARTITION BY customer_id ORDER BY order_amount DESC) AS Ranks
FROM cte1
WHERE Total_count >= 2
)
SELECT * FROM cte11
WHERE ranks IN (2)
ORDER BY customer_id,order_amount desc
--------------------------------------------Accenture SQL Interview Questions------------------------------------------------------------------------------------
---11.	Find the second-highest salary from the Employees table using a subquery.	
SELECT MAX(salary) AS Second_Highest_salary FROM Employees WHERE salary < (SELECT MAX(salary) AS Highest_salary FROM Employees)
---12.	Find the highest-paid employee in each department.	JOIN, correlated subquery
SELECT * FROM Employees e1 WHERE salary IN (SELECT MAX(salary) FROM Employees e11 WHERE e11.department = e1.department )
---13.	Retrieve departments that do not have any employees.	LEFT JOIN, NOT EXISTS
SELECT * FROM Departments d WHERE NOT EXISTS(SELECT 1 FROM Employees e WHERE e.dept_id = d.dept_id)
---14.	Find customers who placed orders in June 2026 but did not place any orders in July 2026.	
;with cte1 as(
SELECT customer_id AS cust1 FROM orders WHERE YEAR(order_date) = '2026' AND MONTH(order_date) = '06'
),cte2 as(
SELECT customer_id AS cust2 FROM orders WHERE YEAR(order_date) = '2026' AND MONTH(order_date) = '07'
)
SELECT *
FROM cte1 a
LEFT JOIN cte2 b
ON a.cust1 = b.cust2
WHERE b.cust2 IS NULL
---15.	Find customers whose total order amount is greater than the average total order amount across all customers.	
SELECT customer_id,SUM(order_amount) AS Total_order_amount FROM orders GROUP BY customer_id
HAVING SUM(order_amount) > (SELECT AVG(order_amount)  FROM orders)
---16.	Retrieve employees earning more than their respective department's average salary.	
SELECT * FROM Employees e WHERE e.salary > (SELECT AVG(e1.salary) FROM Employees e1 WHERE e1.department = e.department)
---17.	Find orders that have no corresponding payment record in the Payments1 table.
SELECT * FROM orders o WHERE  NOT  EXISTS(SELECT 1 FROM Payments1 p WHERE o.order_id = p.order_id)
---18.	Display customer names, order IDs, order amounts, and payment id. Include orders that do not have a payment record.	
SELECT c.customer_name, o.order_id,o.order_amount,p.payment_id,p.payment_status
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id
LEFT JOIN Payments1 p ON o.order_id = p.order_id
WHERE p.payment_id IS NULL
---19.	Find the department with the highest average employee salary. Display department name and average salary.
SELECT TOP 1 department,AVG(salary) AS Average_salary FROM Employees WHERE department IS NOT NULL GROUP BY department ORDER BY 2 DESC
---20.	Find customers who have placed at least one order with an amount greater than the average order amount.
;with cte1 as(
SELECT *,COUNT(order_id)OVER(PARTITION BY customer_id) AS Total_count FROM orders
),cte11 as(
SELECT *,AVG(order_amount)OVER() AS Average_order_amount
FROM cte1 
WHERE Total_count > 1
)
SELECT * FROM cte11
WHERE  order_amount > Average_order_amount
ORDER BY  order_amount DESC