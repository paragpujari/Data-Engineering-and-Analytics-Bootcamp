-------------------------------------------------------COUNT-----------------------------------------------------------------------------------
---1.	Count the total number of employees in the Employees table
SELECT COUNT(1) AS Total_employees FROM Employees
---2.	Count the total number of employees whose salary is not NULL
SELECT COUNT(1) AS Total_employees FROM Employees WHERE salary IS NOT NULL
---3.	Count the total number of employees whose department is not NULL
SELECT COUNT(1) AS Total_employees FROM Employees WHERE department IS NOT NULL
---4.	Count the total number of employees whose email is not NULL
SELECT COUNT(1) AS Total_employees FROM Employees WHERE email IS NOT NULL
---5.	Count the total number of active employees
SELECT COUNT(1) AS Total_active_employees FROM Employees WHERE status IN ('Active')
---6.	Count the total number of distinct departments available in the Employees table
SELECT COUNT(DISTINCT department) AS Total_distinct_departments FROM Employees WHERE department IS NOT NULL
---7.	Count the total number of distinct cities in which employees are located
SELECT COUNT(DISTINCT city) AS Total_distinct_cities FROM Employees WHERE city IS NOT NULL
---8.	Count the number of employees hired during 2023
SELECT COUNT(1) AS Total_employees FROM Employees WHERE YEAR(Hire_Date) = '2023'
---9.	Count the number of employees whose salary is greater than ₹1,00,000
SELECT COUNT(1) AS Total_employees FROM Employees WHERE salary > 100000
---10.	Count the number of customers available in the Customers table
SELECT COUNT(1) AS Total_customers FROM customers 
---11.  A company wants to identify how many employees have incomplete email information. Count employees whose email is NULL
SELECT COUNT(1) AS Total_employees FROM Employees WHERE email IS NULL
---12.  Count the total number of orders placed in the Orders table
SELECT COUNT(1) AS Total_orders FROM orders
---13.  Count the number of orders with a negative order amount
SELECT COUNT(1) AS Total_orders FROM orders WHERE order_amount < 0
---14.  Count the number of successful payments in the Payments1 table
SELECT COUNT(1) AS Total_successful_payments FROM Payments1 WHERE payment_status = 'Success'
---15.  An e-commerce company wants to measure its payment failure volume. Count the total number of failed payments
SELECT COUNT(1) AS Total_failed_payments FROM Payments1 WHERE payment_status = 'Failed'