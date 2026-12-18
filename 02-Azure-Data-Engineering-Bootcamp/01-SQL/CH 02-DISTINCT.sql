------------------------------------------------DISTINCT-----------------------------------------------------------------------------------
---1.	Display all unique department names from the Employees table
SELECT DISTINCT department AS Unique_department FROM Employees WHERE department IS NOT NULL ORDER BY 1
---2.	Display all unique cities where employees are located
SELECT DISTINCT city AS Unique_city FROM Employees WHERE city IS NOT NULL ORDER BY 1
---3.	Display all unique employee statuses from the Employees table
SELECT DISTINCT status AS Unique_employee_status FROM Employees WHERE status IS NOT NULL ORDER BY 1
---4.	Display all unique combinations of department and city from the Employees table
SELECT DISTINCT department,city FROM Employees
---5.	Display all unique combinations of customer_id and order_amount from the Orders table
SELECT DISTINCT customer_id, order_amount FROM orders
---6.	Display all unique product categories from the Products table
SELECT DISTINCT category AS Unique_product_category FROM products ORDER BY 1
---7.	Display all unique combinations of payment_mode and payment_status from the Payments1 table
SELECT DISTINCT payment_mode, payment_status FROM Payments1
---8.	The HR team wants to identify all unique cities from which employees have been hired. Display the distinct cities from the Employees table
SELECT DISTINCT city AS Unique_city FROM Employees WHERE city IS NOT NULL ORDER BY 1
---9.	The sales team wants to identify all unique customers who have placed orders. Display distinct customer_id values from the Orders table
SELECT DISTINCT customer_id AS Unique_customer_id FROM orders WHERE customer_id IS NOT NULL ORDER BY 1
---10.	The finance team wants to identify all unique payment methods used by customers. Display distinct payment_mode values from the Payments1 table
SELECT DISTINCT payment_mode AS Unique_payment_mode FROM Payments1 WHERE payment_mode IS NOT NULL ORDER BY 1