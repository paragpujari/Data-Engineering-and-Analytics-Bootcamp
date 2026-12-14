---------------------------------------------------AND_BETWEEN_Operators----------------------------------------------------------------------------------
---1.	Write a query to retrieve employees whose salary is between ₹50,000 and ₹1,00,000
SELECT * FROM Employees WHERE salary BETWEEN 50000 AND 100000 ORDER BY salary
---2.	Display employees hired between 2023-01-01 and 2023-12-31
SELECT * FROM Employees WHERE Hire_Date BETWEEN '2023-01-01' AND '2023-12-31' ORDER BY Hire_Date
---3.	Retrieve products whose price is between ₹1,000 and ₹10,000
SELECT * FROM products WHERE price BETWEEN 1000 AND 10000 ORDER BY price
---4.	Display orders where the order amount is between ₹500 and ₹2,000
SELECT * FROM orders WHERE order_amount BETWEEN 500 AND 2000 ORDER BY order_amount
---5.	Retrieve active employees from the IT department whose salary is greater than ₹1,00,000
SELECT * FROM Employees WHERE status IN ('Active') AND department IN ('IT') AND salary > 100000 ORDER BY salary
---6.	Retrieve employees from the IT or Finance department whose salary is between ₹75,000 and ₹1,50,000
SELECT * FROM Employees WHERE department IN ('IT','Finance') AND salary BETWEEN 75000 AND 150000 ORDER BY salary
---7.	Retrieve orders placed between 2026-06-01 and 2026-06-30 where the order amount is between ₹1,000 and ₹3,000
SELECT * FROM orders WHERE order_date BETWEEN '2026-06-01' AND '2026-06-30' AND order_amount BETWEEN 1000 AND 3000 ORDER BY order_date
---8.	
/*
Retrieve employees who:
- Are from Bangalore or Pune.
- Have a salary between ₹60,000 and ₹1,50,000.
- Have Active status.
*/
SELECT * FROM Employees WHERE city IN ('Bangalore','Pune') AND salary BETWEEN 60000 AND 150000 AND status IN ('Active')
---9.	Retrieve Electronics products whose price is between ₹5,000 and ₹80,000 and whose product name is not NULL
SELECT * FROM products WHERE category IN ('Electronics') AND price BETWEEN 5000 AND 80000 AND product_name IS NOT NULL
---10.	Retrieve orders belonging to customer IDs between 101 and 105 where the order amount is greater than ₹1,000 and less than ₹5,000
SELECT * FROM orders WHERE customer_id BETWEEN 101 AND 105 AND (order_amount > 1000 and order_amount < 5000) ORDER BY customer_id
---11.	The HR team wants to identify employees eligible for a salary review. Retrieve active employees hired between 2023-01-01 and 2024-12-31 whose salaries are between ₹50,000 and ₹1,30,000
SELECT * FROM Employees WHERE status IN ('Active') AND Hire_Date BETWEEN '2023-01-01' AND '2024-12-31' AND salary BETWEEN 50000 AND 130000 ORDER BY Hire_Date
---12.	The sales team wants to analyze June 2026 orders. Retrieve orders placed between 2026-06-01 and 2026-06-30 with order amounts between ₹1,500 and ₹5,000
SELECT * FROM orders WHERE order_date BETWEEN '2026-06-01' AND '2026-06-30' AND order_amount BETWEEN 1500 AND 5000 ORDER BY order_date
---13.	An e-commerce company wants to identify premium Electronics products. Retrieve products with prices between ₹10,000 and ₹80,000, excluding products priced exactly ₹10,000
SELECT * FROM products WHERE price BETWEEN 10000 AND 80000 AND price <> 10000 ORDER BY price
---14.	
/*
Management wants a list of employees who meet all the following conditions:
- Department is IT or Finance.
- Salary is between ₹1,00,000 and ₹1,80,000.
- Status is Active.
- City is not Mumbai.
*/
SELECT * FROM Employees WHERE department IN ('IT','Finance') AND salary BETWEEN 100000 AND 180000 AND status IN ('Active') AND city NOT IN ('Mumbai') ORDER BY salary
---15.	
/*
Payment and Order Audit: The finance team wants to identify successful UPI payments for high-value orders. Retrieve records by joining Orders and Payments1 where:
- Payment mode is UPI.
- Payment status is Success.
- Order date is between 2026-07-01 and 2026-09-30.
- Order amount is between ₹500 and ₹5,000
*/
SELECT *
FROM orders o
JOIN Payments1 p
ON   o.order_id = p.order_id
WHERE p.payment_mode = 'UPI' 
AND p.payment_status = 'Success'
AND o.order_date BETWEEN '2026-07-01' AND '2026-09-30'
AND o.order_amount BETWEEN 500 AND 5000
ORDER BY o.order_amount