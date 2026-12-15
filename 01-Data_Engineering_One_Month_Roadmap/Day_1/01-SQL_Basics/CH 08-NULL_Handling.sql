---------------------------------------------------NULL Handling------------------------------------------------------------------------------
---1.	Write a query to retrieve all employees whose department value is NULL
SELECT * FROM Employees WHERE department IS NULL
---2.	Retrieve employees whose salary is NULL
SELECT * FROM Employees WHERE salary IS NULL
---3.	Retrieve all employees whose email is NULL
SELECT * FROM Employees WHERE email IS NULL
---4.	Retrieve employees whose dept_id is NULL
SELECT * FROM Employees WHERE dept_id IS NULL
---5.   Retrieve employees whose salary, department, email, and dept_id are all NOT NULL
SELECT * FROM Employees WHERE salary IS NOT NULL AND department IS NOT NULL AND email IS NOT NULL AND dept_id IS NOT NULL
---6.	Retrieve all employees whose email value is NULL
SELECT emp_id,emp_name,department,salary,email,ISNULL(email,'Email is null') as new_mail FROM Employees where email IS NULL
---7.   Retrieve employees whose salary is NULL and replace it with a default value
SELECT *,ISNULL(salary,0) as new_salary FROM Employees WHERE salary IS NULL
---8.	Retrieve all employees whose department value is NULL and replace it with a default value Called 'Unknown'
SELECT *,ISNULL(department,'Unknown') as new_department FROM Employees WHERE department IS NULL
---9.	Retrieve employees whose salary is either NULL or less than ₹50,000. Use ISNULL() to handle missing salary values in the WHERE condition
SELECT *,ISNULL(salary,0) as new_salary FROM Employees WHERE salary IS NULL OR salary < 50000 ORDER BY salary
---10.	Replace the null salary value with the first not null salary value of Employees
SELECT *,COALESCE(salary,(SELECT top 1 salary FROM Employees WHERE salary IS NOT NULL ORDER BY emp_id ASC)) FROM Employees ORDER BY emp_id
---11.  Write a query to display employee name and a contact/identification field using COALESCE(), returning the first available non-NULL value from email, department, and city
SELECT 
emp_name																	,
COALESCE(email,department,city) AS Contact_identification_field
FROM Employees
ORDER BY 1
---12.  Write a query to display employee name, salary, and a calculated salary field where NULL salary is replaced with 50,000. Display the result using both ISNULL() and COALESCE()
SELECT emp_name,salary,ISNULL(salary,50000) AS calculated_salary_1,COALESCE(salary,50000) AS calculated_salary_2 FROM Employees 
---13.	Write a query to display order_id, customer_id, and order_amount. Replace NULL order amounts with 0 using COALESCE()
SELECT order_id, customer_id,order_amount as original_order_amount, COALESCE(order_amount,0) as new_order_amount FROM orders
---14.	Write a query to calculate the average order amount per customer by dividing total order amount by the number of orders. Use NULLIF() to prevent division by zero
SELECT customer_id, SUM(order_amount)/NULLIF(COUNT(order_id),0) AS Average_order_amount FROM orders GROUP BY customer_id ORDER BY 2 DESC
---15.	Write a query to display product_id, product_name, and price. Use NULLIF() to convert zero prices into NULL values
SELECT product_id, product_name, price as original_price, NULLIF(price,0) as new_price FROM products ORDER BY 1
---16.	Write a query to display employee name and salary. First, convert salary values of 0 into NULL using NULLIF(), then replace the resulting NULL values with 30,000 using COALESCE()
SELECT emp_name,salary as original_salary,COALESCE(NULLIF(salary,0),30000) AS new_salary FROM Employees ORDER BY 1
---17.
/*
The HR team wants to identify incomplete employee records.

Write a query to display:
- Employee ID
- Employee Name
- Department
- Salary
- Email
Replace missing department with 'Not Assigned', missing salary with 0, and missing email with 'Missing Email' using ISNULL() or COALESCE()
*/
SELECT emp_id,emp_name,
department,ISNULL(department,'Not Assigned') as new_department,
salary,ISNULL(salary,0) as new_salary,
email,COALESCE(email,'Missing Email') as new_email
FROM Employees 
WHERE department IS NULL OR salary IS NULL OR email IS NULL
---18. 
/*
	The business team wants to generate a customer order summary.

Write a query to display each customer's:
- Customer ID
- Customer Name
- Total Order Amount
If a customer has no matching orders or the calculated total is NULL, display 0 using ISNULL() or COALESCE().
*/
SELECT 
c.customer_id														,
c.customer_name														,
ISNULL(SUM(o.order_amount),0)		AS Total_order_amount1          ,
COALESCE(SUM(o.order_amount),0)		AS Total_order_amount2
FROM customers c
LEFT JOIN orders o
ON   c.customer_id = o.customer_id
GROUP BY
c.customer_id														,
c.customer_name
ORDER BY 3 DESC
---19.
/*
The finance team wants a payment report.

Write a query to display:
- Payment ID
- Order ID
- Payment Mode
- Payment Status
Replace NULL payment modes with 'Unknown Mode' and NULL payment statuses with 'Not Processed' using COALESCE().
*/
SELECT 
payment_id,order_id,payment_mode,payment_status,
COALESCE(payment_mode,'Unknown Mode') as new_payment_mode				,
COALESCE(payment_status,'Not Processed') as new_payment_status
FROM Payments1
ORDER BY 1
---20.
/*
	The finance team calculates the average order value using total order amount divided by the number of orders.

Write a query using NULLIF() to prevent division-by-zero errors. If the calculated average is NULL, display 0 using ISNULL() or COALESCE()
*/

SELECT COALESCE(SUM(order_amount)/NULLIF(COUNT(order_id),0),0) AS Average_order_amount FROM orders
---21.
/*
	The HR analytics team wants standardized employee information for reporting.

Write a query to display:
- Employee ID
- Employee Name
- Department
- Salary
- Email
- Department ID
    Apply the following requirements:
- Replace NULL department with 'Unassigned'.
- Replace NULL salary with 0.
- Replace zero salary with NULL using NULLIF().
- Replace NULL email with 'Email Not Available'.
- Replace NULL department ID with 999.
- Use COALESCE() wherever appropriate to handle multiple possible NULL values.
*/
SELECT 
emp_id,
emp_name,
COALESCE(department,'Unassigned') as department,
COALESCE(salary,0) as salary				   ,
NULLIF(COALESCE(salary,0),0)   as new_salary   ,
COALESCE(email,'Email Not Available') AS new_email ,
COALESCE(dept_id,999)  AS dept_id
FROM Employees