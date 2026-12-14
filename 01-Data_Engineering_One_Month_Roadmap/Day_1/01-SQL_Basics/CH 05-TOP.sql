-----------------------------------------------------------TOP--------------------------------------------------------------------------------------------
---1. Write a SQL query to retrieve the first 5 records from the Employees table using TOP
SELECT TOP 5 * FROM Employees
---2. Write a SQL query to retrieve the top 3 highest-paid employees from the Employees table
SELECT TOP 3 * from Employees ORDER BY salary DESC
---3. Write a SQL query to retrieve the top 5 lowest-paid employees from the Employees table
SELECT TOP 5 * FROM Employees ORDER BY salary ASC
---4. Write a SQL query to retrieve the top 3 most expensive products from the Products table
SELECT TOP 3 * FROM products ORDER BY price DESC
---5. Write a SQL query to retrieve the top 5 most recent orders from the Orders table
SELECT TOP 5 * FROM Orders ORDER BY order_date DESC
---6. Write a SQL query to retrieve the top 3 highest-paid employees belonging to the IT department
SELECT TOP 3 * FROM Employees WHERE department IN ('IT') ORDER BY salary DESC
---7. Write a SQL query to retrieve the top 5 employees with the earliest hire dates
SELECT TOP 5 * FROM Employees ORDER BY Hire_Date ASC
---8. Write a SQL query to retrieve the top 3 highest-value orders placed by customer ID 101
SELECT TOP 3 * FROM orders WHERE customer_id IN ('101') ORDER BY order_amount DESC
---9. Write a SQL query to retrieve the top 5 most expensive products belonging to the Electronics category
SELECT TOP 5 * FROM products WHERE category IN ('Electronics') ORDER BY price DESC
---10. Write a SQL query to retrieve the top 3 payment records based on the highest payment IDs
SELECT TOP 3 * FROM Payments1 ORDER BY payment_id DESC
---11.	The HR department wants to identify the top 5 highest-paid employees for an annual compensation review. Write a query to retrieve those employees using TOP
SELECT TOP 5 * FROM Employees ORDER BY salary DESC
---12. Management wants to recognize the 3 most recently hired employees. Write a query to retrieve the top 3 employees based on their hire dates
SELECT TOP 3 * FROM Employees ORDER BY Hire_Date DESC
---13. The sales team wants to identify the 5 highest-value orders across all customers to investigate major transactions. Write a query to retrieve those orders
SELECT TOP 5 * FROM orders ORDER BY order_amount DESC
---14. The inventory team wants to identify the 3 cheapest products available in the product catalog to plan a low-cost promotional campaign. Write a query to retrieve those products
SELECT TOP 3 * FROM products ORDER BY price ASC
---15. The finance team wants to review the 5 most recent payment records based on payment IDs to investigate the latest payment transactions. Write a query to retrieve those records
SELECT TOP 5 * FROM Payments1 ORDER BY payment_id DESC