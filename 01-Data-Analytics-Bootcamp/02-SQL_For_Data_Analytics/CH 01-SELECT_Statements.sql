---------------------------------------------------------SELECT Statements--------------------------------------------------------------------------------
/*
	SELECT ----->	It is used to fetch the data from the database table.

	Syntax:---

	SELECT col1, col2,....,coln FROM database_table;
*/
----------------------------------------------------------Coding Interview Questions----------------------------------------------------------------------

---------------------------------Basic Level--------------------------------------------------
--1.	Retrieve all columns and records from the Employees table.
SELECT * FROM Employees
--2.	Retrieve only emp_id, emp_name, department and salary from Employees.
SELECT emp_id,emp_name,department,salary FROM Employees ORDER BY 1
--3.	Display all employees whose salary is greater than 100000.
SELECT * FROM Employees WHERE salary > 100000 ORDER BY salary
--4.	Retrieve employees who belong to the IT department.
SELECT * FROM Employees WHERE department IN ('IT') ORDER BY salary
--5.	Display employees who live in Delhi or Mumbai.
SELECT * FROM Employees WHERE city IN ('Delhi','Mumbai') ORDER BY salary
--6.	Retrieve employees whose salary is between 50000 and 100000.
SELECT * FROM Employees WHERE salary BETWEEN 50000 AND 100000 ORDER BY salary
--7.	Display employees whose status is Active.
SELECT * FROM Employees WHERE status IN ('Active')
--8.	Retrieve employees whose department is NULL.
SELECT * FROM Employees WHERE department IS NULL
--9.	Display employees whose names start with the letter 'A'.
SELECT * FROM Employees WHERE emp_name LIKE 'A%' ORDER BY salary
--10.	Retrieve all employees ordered by salary in descending order.
SELECT * FROM Employees ORDER BY salary DESC

---------------------------------Intermediate Level-------------------------------------------
---11.	Retrieve employees whose salary is greater than 100000 and whose status is Active
SELECT * FROM Employees WHERE (salary > 100000) AND (status = 'Active') ORDER BY salary
---12.	Display employees who belong to IT, HR or Finance departments
SELECT * FROM Employees WHERE department IN ('IT','HR','Finance') ORDER BY salary
---13.	Retrieve employees whose city is not Delhi and whose salary is greater than 60000
SELECT * FROM Employees WHERE (city <> 'Delhi') AND (salary > 60000) ORDER BY salary
---14.	Display employees whose names contain the letter 'a'
SELECT * FROM Employees WHERE emp_name LIKE '%a%' 
---15.	Retrieve employees whose email address is NULL
SELECT * FROM Employees WHERE email IS NULL
---16.	Display employees hired between January 1, 2023 and December 31, 2023
SELECT * FROM Employees WHERE Hire_Date BETWEEN '2023-01-01' AND '2023-12-31' ORDER BY Hire_Date
---17.	Retrieve the top 5 highest-paid employees
SELECT TOP 5 * FROM Employees ORDER BY salary DESC
---18.	Display distinct department names from the Employees table
SELECT DISTINCT department AS Unique_departments FROM Employees ORDER BY 1
---19.	Retrieve employees whose salary is not between 50000 and 100000
SELECT * FROM Employees WHERE salary NOT BETWEEN 50000 AND 100000 ORDER BY salary
---20.	Display employees ordered first by department in ascending order and then by salary in descending order
SELECT * FROM Employees ORDER BY department ASC, salary DESC


--------------------------------Real-World Scenario-Based-------------------------------------------
---21.	HR wants to identify employees who are currently Active and earn more than ₹100,000. Retrieve their employee ID, name, department and salary
SELECT emp_id,emp_name,department,salary FROM Employees WHERE (status = 'Active') AND (salary > 100000) ORDER BY salary
---22.	The HR team wants to find employees who joined the company during 2026. Retrieve their employee details and Hire_Date
SELECT emp_id,emp_name,department,salary,Hire_Date FROM Employees WHERE YEAR(Hire_Date) = '2026' ORDER BY Hire_Date
---23.	The company wants to identify employees who have not provided their email addresses. Retrieve their emp_id, emp_name and email
SELECT emp_id,emp_name,email FROM Employees WHERE email IS NULL
---24.	Management wants to identify employees working in Bangalore, Pune or Hyderabad with a salary greater than ₹60,000
SELECT * FROM Employees WHERE city IN ('Bangalore','Pune','Hyderabad') AND (salary > 60000) ORDER BY salary
---25.	The HR department wants to find the 3 youngest employees based on birth_date
SELECT TOP 3 WITH TIES * FROM Employees ORDER BY birth_date DESC
---26.	The sales team wants to retrieve all orders placed by customer ID 101 during June 2026
SELECT * FROM orders WHERE customer_id = '101' AND YEAR(order_date) = '2026' AND MONTH(order_date) = '6' ORDER BY order_date
---27.	The finance team wants to identify orders having an order amount greater than ₹2,000. Display order_id, customer_id, order_date and order_amount
SELECT order_id,customer_id,order_date,order_amount FROM orders WHERE order_amount > 2000 ORDER BY order_date,order_amount
---28.	The payment team wants to retrieve all payments whose payment_status is Failed or Pending
SELECT * FROM Payments1 WHERE payment_status IN ('Failed','Pending')
---29.	The inventory team wants to retrieve all products belonging to the Electronics category with a price greater than ₹10,000
SELECT * FROM products WHERE category = ('Electronics') AND price > 10000 ORDER BY price
---30.	Management wants to identify the 5 most expensive products in the Products table. Display product_id, product_name, category and price
SELECT TOP 5 product_id,product_name,category,price FROM products ORDER BY price DESC