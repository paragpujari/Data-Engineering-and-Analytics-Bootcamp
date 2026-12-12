---------------------------------------------------WHERE--------------------------------------------------------------------------------------
---1.	Retrieve all employees whose salary is greater than 100,000.
SELECT * FROM Employees WHERE salary > 100000 ORDER BY salary
---2.	Display employees who belong to the IT department and have Active status.
SELECT * FROM Employees WHERE department IN ('IT') AND status = 'Active' ORDER BY salary
---3.	Find customers who belong to either Delhi, Mumbai, or Bangalore.
SELECT * FROM customers WHERE city IN ('Delhi','Mumbai','Bangalore')
---4.	Retrieve products whose price is between 1,000 and 10,000.
SELECT * FROM products WHERE price BETWEEN 1000 AND 10000 ORDER BY price
---5.	Find employees whose department is IT or Finance and whose salary is greater than 100,000
SELECT * FROM Employees WHERE department IN ('IT','Finance') AND salary > 100000 ORDER BY salary
---6.	Retrieve employees whose salary is not between 50,000 and 100,000.
SELECT * FROM Employees WHERE salary NOT BETWEEN 50000 AND 100000 ORDER BY salary
---7.	Find employees whose email address is NULL
SELECT * FROM Employees WHERE email IS NULL
---8.	Retrieve orders placed between June 1, 2026, and June 30, 2026, with an order amount greater than 1,000
SELECT * FROM orders WHERE order_date BETWEEN '2026-06-01' AND '2026-06-30' AND order_amount > 1000 order by order_date,order_amount
---9.	Identify employees who are Active, belong to IT, and earn between 100,000 and 160,000
SELECT * FROM Employees WHERE status = 'Active' AND department IN ('IT') AND salary BETWEEN 100000 AND 160000 ORDER BY salary
---10.	Find orders with a positive order amount placed by customers 101, 102, or 103, excluding orders placed in July 2026
SELECT * FROM orders WHERE (order_amount > 0 AND customer_id IN (101,102,103)) AND (order_date < '2026-07-01' OR order_date > '2026-07-30') ORDER BY order_date