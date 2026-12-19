------------------------------------------------WHERE----------------------------------------------------------------------------------------------
---1.	Display all employees whose salary is greater than ₹100,000
SELECT * FROM Employees WHERE salary > 100000 ORDER BY salary
---2.	Retrieve all employees who belong to the IT department
SELECT * FROM Employees WHERE department IN ('IT') ORDER BY salary
---3.	Display employees who are located in either Delhi or Mumbai
SELECT * FROM Employees WHERE city IN ('Delhi','Mumbai')
---4.	Retrieve employees whose salary is between ₹60,000 and ₹1,20,000
SELECT * FROM Employees WHERE salary BETWEEN 60000 AND 120000 ORDER BY salary ASC
---5.	Display all employees who are currently Active and belong to the IT department
SELECT * FROM Employees WHERE status IN ('Active') and department IN ('IT') ORDER BY salary
---6.	Retrieve all employees whose department is NULL or whose salary is NULL
SELECT * FROM Employees WHERE department IS NULL OR salary IS NULL
---7.	Display all orders where the order amount is negative or greater than ₹3,000
SELECT * FROM orders WHERE order_amount < 0 OR order_amount > 3000 ORDER BY order_amount
---8.	Your company wants to identify customers from Bangalore, Pune, or Hyderabad for a regional marketing campaign. Retrieve all matching customers
SELECT * FROM customers WHERE city IN ('Bangalore','Pune','Hyderabad')
---9.	The finance team wants to investigate successful UPI payments. Retrieve payment records where the payment mode is UPI and payment status is Success
SELECT * FROM Payments1 WHERE payment_mode = 'UPI' AND payment_status = 'Success'
---10.	An e-commerce company wants to identify high-value orders placed during June 2026. Retrieve orders with an order amount greater than ₹1,000 and an order date between June 1, 2026, and June 30, 2026
SELECT * FROM orders WHERE order_amount > 1000 AND (order_date >= '2026-06-01' AND order_date <= '2026-06-30') ORDER BY order_date