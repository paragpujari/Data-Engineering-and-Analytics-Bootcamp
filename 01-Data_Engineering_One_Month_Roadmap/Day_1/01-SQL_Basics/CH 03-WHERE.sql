--------------------------------------------------WHERE-------------------------------------------------------------------------------------------
---1. Write a SQL query to retrieve all employees whose salary is greater than 100000
SELECT * FROM Employees WHERE salary > 100000 ORDER BY salary
---2. Write a SQL query to retrieve employees who belong to the IT department
SELECT * FROM Employees WHERE department IN ('IT') ORDER BY salary
---3. Write a SQL query to retrieve all employees who are currently Active
SELECT * FROM Employees WHERE status IN ('Active') ORDER BY salary
---4. Write a SQL query to find all customers located in Mumbai
SELECT * FROM customers WHERE city IN ('Mumbai') ORDER BY 1
---5. Write a SQL query to retrieve all products whose price is less than 10000
SELECT * FROM products WHERE price < 10000 ORDER BY price
---6. Write a SQL query to retrieve employees whose salary is between 50000 and 100000
SELECT * FROM Employees WHERE salary BETWEEN 50000 and 100000 ORDER BY salary
---7. Write a SQL query to find employees who belong to either the IT or HR department
SELECT * FROM Employees WHERE department IN ('IT','HR') ORDER BY salary
---8. Write a SQL query to retrieve employees who are not in the Active status
SELECT * FROM Employees WHERE status <> 'Active' ORDER BY salary
---9. Write a SQL query to find all orders placed by customer ID 101 where the order amount is greater than 500
SELECT * FROM orders WHERE customer_id = '101' AND order_amount > 500 ORDER BY order_amount
---10. Write a SQL query to retrieve all payment records where the payment status is either Failed or Pending
SELECT * FROM Payments1 WHERE payment_status IN ('Failed','Pending') ORDER BY payment_status
---11.	The HR team wants to identify employees earning at least 100000 annually for an internal compensation review. Write a query to retrieve those employees
SELECT * FROM Employees WHERE salary >= 100000 ORDER BY salary
---12. During an HR data audit, the team wants to identify employees whose department, salary or email information is missing. Write a query to retrieve those employee records
SELECT * FROM Employees WHERE (department IS NULL) OR (salary IS NULL) OR (email IS NULL) ORDER BY salary
---13. The operations team wants to investigate potentially invalid transactions. Write a query to retrieve all orders where the order amount is zero or negative
SELECT * FROM orders WHERE (order_amount = 0) OR (order_amount < 0) ORDER BY order_amount
---14. The e-commerce team wants to identify Electronics products priced between 1000 and 60000 for a promotional campaign. Write a query to retrieve the matching products
SELECT * FROM products WHERE category IN ('Electronics') AND price BETWEEN 1000 AND 60000 ORDER BY price
---15. The finance team wants to investigate unsuccessful payment transactions. Write a query to retrieve all payment records where the payment status is Failed
SELECT * FROM Payments1 WHERE payment_status IN ('Failed')