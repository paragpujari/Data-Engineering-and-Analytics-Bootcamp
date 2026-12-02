--------------------------------------------------------IN BETWEEN---------------------------------------------------------------------------------
---1.	Write a SQL query to display employees who belong to the IT, HR, or Finance departments
SELECT * FROM Employees WHERE department IN ('IT','HR','Finance') ORDER BY salary
---2.	Write a SQL query to retrieve employees whose salaries are between ₹50,000 and ₹1,00,000 using BETWEEN
SELECT * FROM Employees WHERE salary BETWEEN 50000 AND 100000 ORDER BY salary
---3.	Write a SQL query to display products belonging to the Electronics, Furniture, or Appliances categories using IN
SELECT * FROM products WHERE category IN ('Electronics','Furniture','Appliances') ORDER BY price
---4.	Write a SQL query to retrieve employees who work in Delhi, Mumbai, Bangalore, or Pune using IN
SELECT * FROM Employees WHERE city IN ('Delhi','Mumbai','Bangalore','Pune') ORDER BY salary
---5.	Write a SQL query to display orders placed between June 1, 2026, and June 30, 2026
SELECT * FROM orders WHERE order_date BETWEEN '2026-06-01' AND '2026-06-30' ORDER BY order_date
---6.	Write a SQL query to retrieve products whose prices are between ₹1,000 and ₹15,000 using BETWEEN
SELECT * FROM products WHERE price BETWEEN 1000 AND 15000 ORDER BY price
---7.	Write a SQL query to display customers whose cities are Ahmedabad, Bhubaneswar, Hyderabad, or Noida using IN
SELECT * FROM customers WHERE city IN ('Ahmedabad', 'Bhubaneswar', 'Hyderabad','Noida')
---8.	An HR team wants to shortlist employees from IT, Finance, and Marketing departments whose salaries are between ₹60,000 and ₹1,50,000. Write a SQL query
SELECT * FROM Employees WHERE department IN ('IT','Finance','Marketing') AND salary BETWEEN 60000 AND 150000 ORDER BY salary
---9.	An e-commerce company wants to identify successful UPI and Credit Card payments. Write a SQL query to retrieve matching records from the Payments1 table using IN
SELECT * FROM Payments1 WHERE payment_status = 'Success' AND payment_mode IN ('UPI','Credit Card')
---10.	A sales manager wants to analyze orders with an order amount between ₹1,000 and ₹3,000, placed between June 1, 2026, and June 30, 2026. Write a SQL query
SELECT * FROM orders WHERE (order_amount BETWEEN 1000 AND 3000) AND (order_date BETWEEN '2026-06-01' AND '2026-06-30') ORDER BY order_date,order_amount