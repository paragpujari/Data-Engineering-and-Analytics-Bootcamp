-----------------------------------------------NULLIF-------------------------------------------------------------------------------------------
---1.	Write an SQL query using NULLIF() to return NULL when the employee's salary is 0; otherwise, return the original salary
SELECT emp_name,salary,NULLIF(salary,0) as new_salary FROM Employees
---2.	Write an SQL query using NULLIF() to compare the department and city columns. Return NULL when both values are identical
SELECT emp_name,department,city,NULLIF(department,city) as new_entity FROM Employees
---3.   Write an SQL query using NULLIF() to return NULL when the payment_status is 'Success'; otherwise, return the original payment status
SELECT payment_id,payment_status,NULLIF(payment_status,'Success') as new_payment_status FROM Payments1
---4.	Write an SQL query using NULLIF() to prevent division by zero when calculating the average order amount per customer
SELECT c.customer_id, SUM(o.order_amount)*1.0/NULLIF(COUNT(o.order_id),0) AS Average_order_amount
FROM customers c
LEFT JOIN orders o
ON  c.customer_id = o.customer_id
GROUP BY c.customer_id
ORDER BY 2 DESC
---5.	Write an SQL query using NULLIF() to return NULL when order_amount is negative; otherwise, return the original order amount
SELECT order_id,order_amount,NULLIF(order_amount,CASE WHEN order_amount<0 THEN order_amount END) as new_order_Amount FROM orders
---6.	Write an SQL query using NULLIF() to identify employees whose department value is different from 'IT'. Return NULL for employees belonging to the IT department
SELECT emp_id,emp_name,department,NULLIF(department,'IT') as new_department FROM Employees
---7.	Write an SQL query using NULLIF() to return NULL when the payment_mode is 'UPI'; otherwise, return the original payment mode
SELECT payment_id,payment_mode,NULLIF(payment_mode,'UPI') AS new_payment_mode FROM Payments1
---8.	The finance team wants to calculate the ratio of successful payments to total payments. Write an SQL query using NULLIF() to prevent division by zero if the total payment count is zero
;with cte1 as(
	SELECT COUNT(1)*1.0 AS Total_successful_payments FROM Payments1 WHERE payment_status = 'Success'
),cte2 as(
	SELECT COUNT(1) AS Total_payments FROM Payments1
)
SELECT CONVERT(NUMERIC(18,2),(Total_successful_payments/NULLIF(Total_payments,0))) AS Payment_ratio
FROM cte1 a
CROSS JOIN    cte2 b
---9.	The sales team wants to calculate the percentage difference between an order amount and a reference amount of 1000. Use NULLIF() to prevent division by zero when the reference amount is zero.
SELECT order_id, order_amount, ((order_amount - 1000)/NULLIF(1000,0))*100.0 as percentrage_order_difference FROM orders

---10.	The HR team wants to identify employees with valid salary values. Write an SQL query using NULLIF() to treat salary values of 0 as NULL and calculate the average salary without considering zero salaries
;with cte1 as(
 SELECT emp_name,salary,NULLIF(salary,0) as new_salary FROM Employees
)
SELECT SUM(new_salary)*1.0/NULLIF(COUNT(new_salary),0) AS Average_salary FROM cte1