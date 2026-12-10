-------------------------------------------SQL_Coding_Questions---------------------------------------------------------------------------------
---1.	Display employee names, departments, and salaries of employees whose salary is greater than 100,000
SELECT emp_name,department,salary FROM Employees WHERE salary > 100000 ORDER BY salary
---2.	Retrieve all employees who belong to the IT department and have Active status
SELECT emp_name,department,salary,status FROM Employees WHERE department IN ('IT') AND status = 'Active' ORDER BY salary
---3.	Find employees whose salary is between 50,000 and 100,000
SELECT emp_name,department,salary,status FROM Employees WHERE salary BETWEEN 50000 AND 100000 ORDER BY salary
---4.	Retrieve customers who belong to either Delhi, Mumbai, or Bangalore
SELECT * FROM customers WHERE city IN ('Delhi','Mumbai','Bangalore')
---5.	Display all employees whose department is NULL or whose salary is NULL
SELECT * FROM Employees WHERE department IS NULL OR salary IS NULL
---6.	Find the total number of employees in each department
SELECT department,COUNT(1) AS Total_employees FROM Employees GROUP BY department ORDER BY 2 DESC
---7.	Calculate the average salary for each department
SELECT department,AVG(salary) AS Average_salary FROM Employees GROUP BY department ORDER BY 2 DESC
---8.   Find departments having more than 3 employees
SELECT department,COUNT(1) AS Total_employees FROM Employees GROUP BY department HAVING COUNT(1) > 3 ORDER BY 2 DESC
---9.   Retrieve customers who have placed more than 2 orders
SELECT customer_id,COUNT(1) AS Total_orders FROM orders GROUP BY customer_id HAVING COUNT(1) > 2 ORDER BY 2 DESC
---10.	Find payment modes having more than 2 successful payments
SELECT payment_mode,COUNT(1) AS Total_payments FROM Payments1 WHERE payment_status = 'Success' GROUP BY payment_mode HAVING COUNT(1) > 2 ORDER BY 2 DESC

----------------------------------------------SQL_Coding_Challenges----------------------------------------------------------------------------------------------
---1.	Find the second-highest salary from the Employees table using aggregation and filtering concepts
SELECT MAX(salary) AS Second_highest_salary FROM Employees WHERE salary <(
SELECT MAX(salary) AS Maximum_salary FROM Employees
)
---2.	Find departments where the average employee salary is greater than 100,000
SELECT department,AVG(salary) AS Average_employee_salary FROM Employees GROUP BY department  HAVING AVG(salary) > 100000 ORDER BY 2 DESC
---3.	Find customers whose total order amount is greater than 5,000
SELECT customer_id,SUM(order_amount) AS Total_order_amount FROM orders GROUP BY customer_id HAVING SUM(order_amount) > 5000 ORDER BY 2 DESC
---4.	Find product categories having an average product price greater than 10,000
SELECT category,AVG(price) AS Average_product_price FROM products GROUP BY category HAVING AVG(price) > 10000 ORDER BY 2 DESC
---5.	Find customers who have placed at least 3 orders and whose total order amount is greater than 1,000
SELECT customer_id,COUNT(order_id) AS Total_orders, SUM(order_amount) AS Total_order_amount FROM orders GROUP BY customer_id HAVING COUNT(order_id) >= 3 AND SUM(order_amount) > 1000 ORDER BY 2 DESC

--------------------------------------------Accenture SQL Interview Questions------------------------------------------------------------------------------------
---1.	Write a SQL query to find the second-highest salary from the Employees table.	
SELECT MAX(salary) AS Second_highest_salary FROM Employees WHERE salary <(
SELECT MAX(salary) AS Maximum_salary FROM Employees
)
---2.	Find the department-wise employee count and display only departments having more than 2 employees.	
SELECT department,COUNT(1) AS Employee_count FROM Employees WHERE department IS NOT NULL GROUP BY department HAVING COUNT(1) > 2 ORDER BY 2 DESC
---3.	Find the average salary of each department and display departments where the average salary is greater than 100,000.	
SELECT department,AVG(salary) AS Average_salary FROM Employees WHERE department IS NOT NULL GROUP BY department HAVING AVG(salary) > 100000 ORDER BY 2 DESC
---4.	Find customers who have placed more than 2 orders.	
SELECT customer_id,COUNT(1) AS Total_orders FROM orders GROUP BY customer_id HAVING COUNT(1) > 2 ORDER BY 2 DESC
---5.	Find the total order amount for each customer and display customers whose total order amount exceeds 5,000.	
SELECT customer_id,SUM(order_amount) AS Total_order_amount FROM orders GROUP BY customer_id HAVING SUM(order_amount) > 5000 ORDER BY 2 DESC
---6.	Find employees who belong to the IT department, have Active status, and earn more than 100,000.	
SELECT * FROM Employees WHERE department = 'IT' AND status = 'Active' AND salary > 100000 ORDER BY salary
---7.	Find the department with the highest total salary expenditure.	
SELECT TOP 1 department,SUM(salary) AS Total_salary_Expenditure FROM Employees WHERE department IS NOT NULL GROUP BY department ORDER BY 2 DESC
---8.	Find payment modes having more than 2 successful transactions.	
SELECT payment_mode,COUNT(1) AS Total_successful_transactions FROM Payments1 WHERE payment_status = 'Success' GROUP BY payment_mode HAVING COUNT(1) > 2 ORDER BY 2 DESC 
---9.	Find customers who have placed orders in June 2026 with a total order amount greater than 2,000.	
SELECT customer_id,SUM(order_amount)  AS Total_order_amount
FROM orders 
WHERE YEAR(order_date) = '2026' and MONTH(order_date) = '06' 
GROUP BY customer_id
HAVING SUM(order_amount) > 2000
ORDER BY 2 DESC
---10.	Find departments having at least 2 employees earning more than 100,000.
SELECT department,COUNT(1) AS Total_employees
FROM Employees 
WHERE salary > 100000
GROUP BY department
HAVING COUNT(1) >= 2
ORDER BY 2 DESC