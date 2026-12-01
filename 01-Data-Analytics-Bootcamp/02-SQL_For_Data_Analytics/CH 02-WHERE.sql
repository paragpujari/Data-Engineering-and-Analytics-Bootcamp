---------------------------------------------------WHERE---------------------------------------------------------------------------------------

--Q1. Write a SQL query to retrieve all employees who belong to the IT department.
SELECT * FROM Employees WHERE department = 'IT'

---Q2. Write a SQL query to retrieve employees whose salary is greater than ₹100,000.
SELECT * FROM Employees WHERE salary > 100000 ORDER BY salary

---Q3. Write a SQL query to retrieve all customers who belong to Bangalore city.
SELECT * FROM customers WHERE city IN ('Bangalore')

---Q4. Retrieve employees who belong to the IT department and have a salary greater than ₹120,000.
SELECT * FROM Employees WHERE department = 'IT' AND salary > 120000 ORDER BY salary

---Q5. Retrieve employees who are either from Delhi or Mumbai and have Active status.
SELECT * FROM Employees WHERE (city = 'Delhi' OR city = 'Mumbai') AND status = 'Active' ORDER BY salary 

---Q6. Retrieve all employees whose salary is between ₹60,000 and ₹130,000.
SELECT * FROM Employees WHERE salary BETWEEN 60000 AND 130000 ORDER BY  salary

--- Q7. Retrieve all orders where the order amount is greater than ₹2,000 and the order date is in June 2026.
SELECT * FROM orders WHERE (order_amount > 2000) and (order_date BETWEEN '2026-06-01' AND '2026-06-30') ORDER BY order_date
/*
Q8. Employee Eligibility: An organization wants to identify employees eligible for a salary revision. Retrieve employees who:
- Have Active status.
- Belong to the IT department.
- Have a salary greater than ₹120,000.
*/
SELECT * FROM Employees WHERE (status = 'Active') AND (department = 'IT') AND (salary > 120000) ORDER BY salary
/*
Q9. Order Monitoring: The finance team wants to identify suspicious orders. Retrieve all orders where:
- Order amount is negative.
- OR order amount is greater than ₹4,000.
*/
SELECT * FROM orders WHERE (order_amount < 0) OR (order_amount > 4000) ORDER BY order_amount
/*
Q10. Data Quality Check: The HR team wants to identify incomplete employee records. Retrieve employees where:
- Department is NULL.
- OR salary is NULL.
- OR email is NULL.
*/
SELECT * FROM Employees WHERE (department IS NULL) OR (salary IS NULL) OR (email IS NULL) 