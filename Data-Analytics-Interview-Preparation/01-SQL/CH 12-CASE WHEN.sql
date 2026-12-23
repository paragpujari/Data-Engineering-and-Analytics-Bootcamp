----------------------------------------------------------CASE WHEN---------------------------------------------------------------------------------
---1.	
/*
Write a SQL query to classify employees based on their salary:
- Salary greater than or equal to 120000 → 'High Salary'
- Salary between 70000 and 119999 → 'Medium Salary'
- Salary below 70000 → 'Low Salary'
- Salary is NULL → 'Not Available'
Display employee name, salary and salary category
*/
SELECT 
emp_name																						,
salary																							,
CASE WHEN salary	IS	NULL	THEN	'Not Available'				
	 WHEN salary   BETWEEN 0 AND 69999	THEN 'Low Salary'
	 WHEN salary   BETWEEN 70000 AND 119999		THEN	'Medium Salary'
												ELSE    'High Salary'
												END AS Salary_Category
FROM Employees 
ORDER BY salary
---2.	
/*
Write a SQL query to display employee name and status description:
- Active → 'Currently Working'
- Inactive → 'Not Working'
- NULL → 'Unknown Status'
*/
SELECT 
emp_name																						,
status																							,
CASE WHEN status = 'Active'		THEN		'Currently Working'
	 WHEN status = 'Inactive'	THEN		'Not Working'
								ELSE		'Unknown Status'
								END AS      Status_Description
FROM Employees 
ORDER BY status
---3.
/*
Write a SQL query to categorize products based on their price:
- Price greater than 50000 → 'Expensive'
- Price between 10000 and 50000 → 'Moderate'
- Price below 10000 → 'Affordable'
Display product name, category, price and price classification
*/
SELECT 
product_name													,
category														,
price															,
CASE WHEN price > 50000					  THEN	'Expensive'
	 WHEN price BETWEEN 10000 AND 50000   THEN  'Moderate'
										  ELSE  'Affordable'
										  END AS Price_Classification

FROM products 
ORDER BY price
---4.
/*
	Write a SQL query to classify employees into age groups using their birth dates:
- Age below 25 → 'Junior'
- Age between 25 and 30 → 'Mid-Level'
- Age above 30 → 'Senior'
Display employee name, birth date and age group.
*/
;with cte as(
SELECT *,DATEDIFF(YEAR,birth_date,CONVERT(DATE,GETDATE())) AS Age,
CASE WHEN DATEADD(YEAR,DATEDIFF(YEAR,birth_date,CONVERT(DATE,GETDATE())),birth_date) > CONVERT(DATE,GETDATE()) THEN 1 ELSE 0 END
AS Accurate_age
FROM Employees 
WHERE birth_date IS NOT NULL
)
SELECT emp_name,birth_date,Age,Accurate_age,(Age - Accurate_age) AS Exact_Age,
		 CASE WHEN (Age - Accurate_age) > 30					THEN	'Senior'		
			  WHEN (Age - Accurate_age) BETWEEN 25 AND 30	    THEN    'Mid-Level'
																ELSE    'Junior'
																END AS  Age_group
																FROM cte
				ORDER BY 3
---5.
/*
	Write a SQL query to classify orders based on their order amount:
- Amount greater than or equal to 3000 → 'Large Order'
- Amount between 1000 and 2999 → 'Medium Order'
- Amount between 0 and 999 → 'Small Order'
- Negative amount → 'Invalid Order'
Display order ID, customer ID, order amount and order category
*/
SELECT 
order_id										,
customer_id										,
order_amount									,
CASE WHEN order_amount >= 3000					THEN		'Large Order'
	 WHEN order_amount BETWEEN 1000 AND 2999	THEN		'Medium Order'
	 WHEN order_amount BETWEEN  0	AND 999		THEN		'Small Order'
												ELSE		'Invalid Order'
												END  AS   Order_category

FROM orders 
ORDER BY order_amount
---6.
/*
	Write a SQL query to generate a payment result description based on payment status:
- Success → 'Payment Completed'
- Pending → 'Payment Awaiting'
- Failed → 'Payment Unsuccessful'
- Any other value → 'Unknown Payment Status'
Display payment ID, order ID, payment mode, payment status and payment description
*/
SELECT 
payment_id									,
order_id									,
payment_mode								,
payment_status								,
CASE WHEN payment_status = 'Success'		THEN		'Payment Completed'
     WHEN payment_status = 'Pending'		THEN		'Payment Awaiting'
	 WHEN payment_status = 'Failed'			THEN		'Payment Unsuccessful'
											ELSE		'Unknown Payment Status'
											END AS Payment_Description

FROM Payments1 
ORDER BY payment_status
---7.
/*
	Write a SQL query to classify employees based on both department and salary:
- IT employees earning 150000 or more → 'IT High Performer'
- IT employees earning below 150000 → 'IT Employee'
- HR employees → 'HR Employee'
- Finance employees → 'Finance Employee'
- Marketing employees → 'Marketing Employee'
- NULL department → 'Department Not Assigned'
- Any other department → 'Other Department'
Display employee name, department, salary and employee classification
*/
SELECT 
emp_name										,
department										,
salary											,
CASE WHEN department IS  NULL								THEN		'Department Not Assigned'
	 WHEN department IN ('IT')	AND salary	>= 150000		THEN		'IT High Performer'
	 WHEN department IN ('IT')	AND salary  <  150000		THEN		'IT Employee'
	 WHEN department IN ('HR')								THEN		'HR Employee'
	 WHEN department IN ('Finance')							THEN	    'Finance Employee'
	 WHEN department IN ('Marketing')						THEN		'Marketing Employee'
															ELSE        'Other Department'
															END AS Employee_Classification

FROM Employees
ORDER BY department,salary
---8.
/*
	Write a SQL query to classify customers based on their total order value:
- Total order value greater than or equal to 10000 → 'Premium Customer'
- Total order value between 5000 and 9999 → 'Regular Customer'
- Total order value below 5000 → 'Low Value Customer'
- No orders → 'No Purchase'
Display customer ID, customer name, total order value and customer segment
*/
SELECT 
c.customer_id													,
c.customer_name													,
SUM(o.order_amount)				AS  Total_order_value			,
CASE WHEN			SUM(o.order_amount)  >= 10000		        THEN    'Premium Customer'
	 WHEN			SUM(o.order_amount)  BETWEEN 5000 AND 9999	THEN	'Regular Customer'
	 WHEN			SUM(o.order_amount)  <  5000            	THEN	'Low Value Customer'
     WHEN           SUM(o.order_amount)  IS NULL                THEN    'No Purchase'
																END AS  [customer segment]
FROM customers c
LEFT JOIN orders o
ON   c.customer_id = o.customer_id
GROUP BY c.customer_id,c.customer_name
ORDER BY 3 DESC	
---9.
/*
	The business wants to classify monthly sales performance for each customer.

Write a SQL query to classify customer sales based on their total order amount for each month:
- Monthly sales greater than or equal to 10000 → 'Excellent'
- Monthly sales between 5000 and 9999 → 'Good'
- Monthly sales between 1000 and 4999 → 'Average'
- Monthly sales below 1000 → 'Poor'
Display customer ID, month, total monthly sales and performance category
*/
SELECT customer_id, YEAR(order_date) AS [Year],MONTH(order_date) AS [month],SUM(order_amount) AS [total monthly sales],
CASE WHEN  SUM(order_amount) >= 10000			   THEN		'Excellent'
	 WHEN  SUM(order_amount) BETWEEN 5000 AND 9999 THEN		'Good'
	 WHEN  SUM(order_amount) BETWEEN 1000 AND 4999 THEN		'Average'
												   ELSE		'Poor'
												   END AS [performance category]
FROM orders
WHERE order_date IS NOT NULL
GROUP BY customer_id, YEAR(order_date),MONTH(order_date)
ORDER BY 4 DESC
---10.
/*
The HR department wants to identify employees based on salary and employment status.

Write a SQL query to classify employees using the following business rules:
- Active employees earning 120000 or more → 'High Value Active Employee'
- Active employees earning below 120000 → 'Regular Active Employee'
- Inactive employees earning 120000 or more → 'High Salary Inactive Employee'
- Inactive employees earning below 120000 → 'Regular Inactive Employee'
- Missing salary → 'Salary Not Available'
- Missing status → 'Status Not Available'
Display employee ID, employee name, salary, status and employee classification
*/
SELECT 
emp_id														,
emp_name													,
salary														,
status														,
CASE 
     WHEN salary IS NULL								THEN	'Salary Not Available'
	 WHEN status IS NULL								THEN	'Status Not Available'
     WHEN status = 'Active'	    AND salary >= 120000	THEN	'High Value Active Employee'
	 WHEN status = 'Active'     AND salary <  120000	THEN	'Regular Active Employee'
	 WHEN status = 'Inactive'	AND salary >= 120000	THEN	'High Salary Inactive Employee'
	 WHEN status = 'Inactive'   AND salary <  120000	THEN	'Regular Inactive Employee'
														END AS [employee classification]
FROM Employees
ORDER BY status,salary