-----------------------------------------------------------------SELECT-----------------------------------------------------------------------------------
---1.	Write a SQL query to retrieve all columns and records from the Employees table
SELECT * FROM Employees
---2.	Write a SQL query to display only emp_name, department and salary of all employees
SELECT emp_name, department,salary FROM Employees
---3.	Write a SQL query to retrieve customer_id, customer_name and city from the Customers table
SELECT customer_id,customer_name,city FROM customers
---4.	Write a SQL query to display emp_name, salary, city and Hire_Date of employees working in the IT department
SELECT emp_name,salary,city,Hire_Date FROM Employees WHERE department IN ('IT')
---5.	Write a SQL query to retrieve product_name, category and price for all products in the Electronics category
SELECT product_name,category,price FROM products WHERE category IN ('Electronics')
---6.	Write a SQL query to display order_id, customer_id, order_date and order_amount for orders placed in June 2026
SELECT order_id, customer_id, order_date,order_amount FROM orders WHERE order_date >= '2026-06-01' AND order_date <= '2026-06-30'
---7.	Write a SQL query to retrieve all columns from the Employees table for employees whose department is IT and whose city is either Bangalore or Pune
SELECT * FROM Employees WHERE department IN ('IT') AND city IN ('Bangalore','Pune')
---8.	Write a SQL query to display all columns from the Orders table for orders placed by customer 101 or 102 during June and July 2026
SELECT * FROM orders WHERE customer_id IN ('101','102') AND order_date >= '2026-06-01' AND order_date < '2026-08-01' 
---9.	A company wants to identify employees whose records are incomplete. Write a SQL query to retrieve all columns from Employees for employees whose department, salary, email or dept_id information is missing (NULL)
SELECT * FROM Employees WHERE department IS NULL OR salary IS NULL OR email IS NULL OR dept_id IS NULL
---10.	An e-commerce company wants to review successful UPI transactions. Write a SQL query to retrieve all columns from Payments1 for transactions where payment_mode is UPI and payment_status is Success
SELECT * FROM Payments1 WHERE payment_mode = 'UPI' AND payment_status = 'Success'

--------------------------------------------Company Oriented Preparation--------------------------------------------------------------------------
---1.	Write a SQL query to retrieve all columns and records from the Employees table
SELECT * FROM Employees ORDER BY 1
---2.	Write a SQL query to display only emp_id, emp_name and salary columns from the Employees table
SELECT emp_id, emp_name,salary FROM Employees ORDER BY 1
---3.	Write a SQL query to retrieve customer_id, customer_name and city from the Customers table
SELECT customer_id,customer_name,city FROM customers ORDER BY 1
---4.	Write a SQL query to display employee names along with their salary. Rename the output columns as Employee_Name and Monthly_Salary
SELECT emp_name		AS	Employee_Name,	salary AS Monthly_Salary FROM Employees ORDER BY 2 DESC
---5.	Write a SQL query to display product_name, price and calculate the product price after adding an additional ₹500 to each product's price. Name the calculated column as Updated_Price
SELECT product_name,price AS [Original Price]	, 500 + price AS [Updated Price] FROM products ORDER BY 3 DESC
---6.	Write a SQL query to display order_id, customer_id, order_amount and calculate the order amount after applying a 10% increase. Name the calculated column as Revised_Order_Amount
SELECT order_id, customer_id, order_amount,(order_amount*1.10) as Revised_order_amount FROM orders ORDER BY 4 DESC
---7.	Write a SQL query to display employee details along with a calculated column showing annual salary based on monthly salary. Name the column Annual_Salary
SELECT *,(salary*12.0) AS Annual_salary FROM Employees ORDER BY salary
--8.	Write a SQL query to display product_name, price, category and calculate the total price of 5 units of each product. Name the calculated column as Total_Product_Value
SELECT product_name,price	AS  [Original Price], category,	(price * 5)	AS  [Total_Product_Value] FROM products  ORDER BY 4 DESC
---9.	Write a SQL query to generate an employee information report displaying emp_id, emp_name, department, city, monthly salary and annual salary. Rename the output columns with meaningful business-friendly names
SELECT emp_id AS [Employee ID], emp_name AS [Employee Name], department AS [Department Name],city AS [City], salary AS [Monthly Salary], (salary*12.0) AS [Annual Salary] FROM Employees ORDER BY 6 DESC
---10.	Write a SQL query to generate an order information report displaying order_id, customer_id, order_date, order_amount and calculate the order amount for 12 months based on the assumption that the displayed order amount represents a monthly recurring amount. Name the calculated column Annual_Order_Value
SELECT order_id, customer_id, order_date, order_amount,(order_amount*12.0) AS Annual_order_Value FROM orders ORDER BY 5 DESC