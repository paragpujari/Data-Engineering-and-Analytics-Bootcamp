--------------------------------------------------AND OR NOT----------------------------------------------------------------------------------
---1.	Write a SQL query to retrieve employees who belong to the IT department AND have a salary greater than ₹100,000
SELECT * FROM Employees WHERE department = 'IT' AND salary > 100000
---2.	Write a SQL query to retrieve customers who belong to either Bangalore OR Mumbai
SELECT * FROM customers WHERE city = 'Bangalore' OR city = 'Mumbai'
---3.	Write a SQL query to retrieve all employees who are NOT from the IT department
SELECT * FROM Employees WHERE NOT department = 'IT'
---4.	Write a SQL query to retrieve employees who belong to the IT department AND have a salary greater than ₹100,000 AND are Active
SELECT * FROM Employees WHERE department = 'IT' AND salary > 100000 AND status = 'Active'
---5.	Write a SQL query to retrieve customers who belong to either Delhi OR Bangalore AND whose customer ID is greater than 100
SELECT * FROM customers WHERE (city = 'Delhi' OR city = 'Bangalore') AND customer_id > 100 
---6.	Write a SQL query to retrieve orders where the order amount is greater than ₹2,000 AND the customer ID is either 101 OR 102
SELECT * FROM orders WHERE order_amount > 2000 AND (customer_id = '101' OR customer_id = '102') 
---7.	Write a SQL query to retrieve employees who belong to either IT OR Finance but are NOT Inactive
SELECT * FROM Employees WHERE (department = 'IT' OR department = 'Finance') AND NOT status = 'Inactive' 
---8.	Write a SQL query to retrieve products that belong to the Electronics category AND are NOT priced below ₹5,000
SELECT * FROM products WHERE category = 'Electronics' AND NOT price < 5000 ORDER BY price
---9.	A company wants to identify successful UPI transactions and successful Credit Card transactions. Write a SQL query to retrieve payment records where the payment status is Success AND the payment mode is either UPI OR Credit Card
SELECT * FROM Payments1 WHERE payment_status = 'Success' AND (payment_mode = 'UPI' OR payment_mode = 'Credit Card')
---10.	A company wants to identify employees eligible for a special salary review. Retrieve employees who belong to IT OR Finance, have a salary greater than ₹80,000, and are NOT Inactive
SELECT * FROM Employees WHERE (department = 'IT' OR department = 'Finance') AND salary > 80000 AND NOT status = 'Inactive'

--------------------------------------------Company Oriented Preparation--------------------------------------------------------------------------
---1. Write a SQL query to retrieve employees who belong to the IT department AND have a salary greater than 120000
SELECT * FROM Employees WHERE department = 'IT' AND salary > 120000 ORDER BY salary
---2. Write a SQL query to retrieve customers who belong to either Delhi OR Mumbai OR Pune
SELECT * FROM customers WHERE city = 'Delhi' OR city = 'Mumbai' OR city = 'Pune'
---3. Write a SQL query to retrieve all employees whose department is NOT 'IT'
SELECT * FROM Employees WHERE NOT department = 'IT' ORDER BY salary
---4. Write a SQL query to retrieve employees who belong to the IT department AND have a salary greater than 100000 AND their employment status is 'Active'
SELECT * FROM Employees WHERE department IN ('IT') AND salary > 100000 AND status = 'Active' ORDER BY salary
---5. Write a SQL query to retrieve employees who belong to either the HR or Finance department AND have a salary greater than 60000
SELECT * FROM Employees WHERE department IN ('HR','Finance') AND salary > 60000 ORDER BY salary
---6. Write a SQL query to retrieve all orders where the order amount is greater than 2000 AND the customer ID is either 101, 102 or 108, but NOT customer ID 102
SELECT * FROM orders WHERE order_amount > 2000 AND customer_id IN (101,102,108) AND customer_id <> (102) ORDER BY customer_id,order_amount
---7. Write a SQL query to retrieve employees who belong to the IT or Finance department AND whose city is NOT Delhi or Mumbai
SELECT * FROM Employees WHERE department IN ('IT','Finance') AND city NOT IN ('Delhi','Mumbai') ORDER BY salary
---8. Write a SQL query to retrieve all payment records where the payment status is NOT 'Success' AND the payment mode is NOT 'Cash' or 'Debit Card'
SELECT * FROM Payments1 WHERE payment_status NOT IN ('Success') AND payment_mode NOT IN ('Cash','Debit Card')
---9. 
/*
A company wants to identify employees eligible for a special performance review.

Retrieve employees who satisfy either of these conditions:
- Employees belonging to the IT department with a salary greater than 140000.
- Employees belonging to the Finance department with a salary greater than 80000.
Exclude employees whose employment status is 'Inactive'.

Write a SQL query using the Employees table
*/
SELECT * FROM Employees WHERE ((department = 'IT' AND salary > 140000) OR (department = 'Finance' AND salary > 80000)) AND NOT status = 'Inactive' ORDER BY salary 
---10.	
/*
An e-commerce company wants to identify orders requiring payment investigation.

Retrieve payment records satisfying the following conditions:
- Payment status is either 'Pending' or 'Failed'.
- Payment mode must NOT be 'Cash'.
- Payment mode must be either 'UPI' or 'Credit Card'.
Write a SQL query using the Payments1 table
*/
SELECT * FROM Payments1 WHERE payment_status IN ('Pending','Failed') AND NOT payment_mode = 'Cash' AND payment_mode IN ('UPI','Credit Card')