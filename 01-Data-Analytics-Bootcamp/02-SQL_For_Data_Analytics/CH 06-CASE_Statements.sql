----------------------------------------------------------CASE Statements----------------------------------------------------------------------------
/*
	1.	
Write a SQL query using CASE to classify employees based on their salary:
- Salary greater than or equal to 150000 → 'High Salary'
- Salary between 100000 and 149999 → 'Medium Salary'
- Salary below 100000 → 'Low Salary'

Display emp_name, salary, and salary_category.
*/
SELECT emp_name,salary,CASE WHEN salary >= 150000						  THEN 'High Salary'
              WHEN salary >= 100000 AND  salary < 150000  THEN 'Medium Salary'
														  ELSE 'Low Salary'
														  END AS Salary_Category
			  FROM Employees ORDER BY salary
/*
2.	Write a SQL query using CASE to display employee status:
- Active → 'Currently Working'
- Inactive → 'Not Working'
- NULL → 'Status Not Available'

Display emp_name, status, and status_description
*/
SELECT emp_name,status,CASE WHEN status = 'Active'   THEN 'Currently Working'
			  WHEN status = 'Inactive' THEN 'Not Working'
			  ELSE                          'Status Not Available'
			  END AS status_description
			  FROM Employees
			  ORDER BY status
/*
3.	Write a SQL query using CASE to categorize products:
- Price greater than 50000 → 'Expensive'
- Price between 10000 and 50000 → 'Moderate'
- Price below 10000 → 'Affordable'

Display product_name, price, and price_category.
*/
SELECT product_name,price,CASE WHEN price > 50000						THEN 'Expensive'
							   WHEN price  >= 10000 AND price < 50000   THEN 'Moderate'
																		ELSE 'Affordable'
																		END AS price_category
							   FROM products ORDER BY price
/*
4.	Write a SQL query using CASE to calculate employee bonuses based on department:
- IT → 15% of salary
- HR → 10% of salary
- Finance → 12% of salary
- Marketing → 8% of salary
- Other departments → 5% of salary
Display emp_name, department, salary, and bonus_amount.
*/

SELECT emp_name,department,salary,CASE WHEN department = 'IT'	    THEN (15/100.0)*salary
									   WHEN department = 'HR'	    THEN (10/100.0)*salary 
									   WHEN department = 'Finance'  THEN (12/100.0)*salary 
									   WHEN department = 'Marketing'THEN (8/100.0)*salary 
																	ELSE (5/100.0)*salary 
																	END AS bonus_amount
																	FROM Employees 
																	ORDER BY department

/*
5.	Write a SQL query using CASE to classify orders:
- Order amount greater than or equal to 3000 → 'Large Order'
- Order amount between 1000 and 2999 → 'Medium Order'
- Order amount between 1 and 999 → 'Small Order'
- Order amount less than or equal to 0 → 'Invalid Order'
Display order_id, customer_id, order_amount, and order_category.
*/

SELECT order_id,customer_id,order_amount, CASE WHEN order_amount >= 3000						  THEN 'Large Order'
                                               WHEN order_amount >= 1000 AND order_amount <= 2999 THEN 'Medium Order'
											   WHEN order_amount >= 1    AND order_amount <= 999  THEN 'Small Order'
																								  ELSE 'Invalid Order'
																								  END AS order_category
																								  FROM orders
																								  ORDER BY order_amount
/*
6.	Write a SQL query using CASE to classify employees based on their age:
- Age below 25 → 'Young'
- Age between 25 and 30 → 'Early Career'
- Age between 31 and 40 → 'Mid Career'
- Age above 40 → 'Senior'
Display emp_name, birth_date, and age_category.
*/
;with cte as(
SELECT *,DATEDIFF(YEAR,birth_date,GETDATE()) AS Age FROM Employees
)
SELECT *,CASE WHEN Age > 40  THEN 'Senior' 
			  WHEN Age >= 31 AND Age <= 40 THEN 'Mid Career'
			  WHEN Age >= 25 AND Age <= 30 THEN 'Early Career'
			                               ELSE 'Young'
										   END AS Age_category
			  FROM cte ORDER BY Age
/*
7.	Write a SQL query using CASE to classify customers based on their order amount.

Use the following conditions:
- Total order amount greater than or equal to 10000 → 'Premium Customer'
- Total order amount between 5000 and 9999 → 'Regular Customer'
- Total order amount below 5000 → 'Low Value Customer'
Display customer_id, total_order_amount, and customer_category.
*/
;with cte as(
SELECT customer_id AS customer_id,SUM(order_amount) AS Total_order_amount
FROM orders
GROUP BY customer_id
)
SELECT customer_id, Total_order_amount,CASE WHEN Total_order_amount >= 10000							   THEN 'Premium Customer'
                                            WHEN Total_order_amount >= 5000 AND Total_order_amount <= 9999 THEN 'Regular Customer'
																										   ELSE 'Low Value Cusdtomer'
																										   END AS customer_category
											FROM cte
											ORDER BY 2
/*
8.   Write a SQL query using CASE to generate a payment description based on payment_status:
- Success → 'Payment Completed'
- Pending → 'Awaiting Payment'
- Failed → 'Payment Failed'
- Other values → 'Unknown Status'
Display payment_id, order_id, payment_status, and payment_description.
*/

SELECT payment_id,order_id,payment_status,CASE WHEN payment_status = 'Success' THEN 'Payment Completed'
											   WHEN payment_status = 'Pending' THEN 'Awaiting Payment'
											   WHEN payment_status = 'Failed'  THEN 'Payment Failed'
																			   ELSE 'Unknown Status'
																			   END AS payment_description
											   FROM Payments1
											   ORDER BY 3
/*
9.   Write a SQL query using CASE to identify incomplete employee records.

Apply the following conditions:
- department is NULL → 'Missing Department'
- salary is NULL → 'Missing Salary'
- email is NULL → 'Missing Email'
- All fields are available → 'Complete Record'
Display emp_id, emp_name, and record_status.
*/

SELECT emp_id,emp_name,CASE WHEN department IS NULL THEN 'Missing Department'
                            WHEN salary     IS NULL THEN 'Missing Salary'
							WHEN email      IS NULL THEN 'Missing Email'
							                        ELSE 'Complete Record'
													END AS record_status
							FROM Employees
							ORDER BY department
/*
10.	A company wants to identify potentially problematic orders.

Write a SQL query using CASE to classify orders based on these conditions:
- Order amount less than 0 → 'Negative Order'
- Order amount equal to 0 → 'Zero Value Order'
- Order amount greater than or equal to 5000 → 'High Value Order'
- Order amount between 1 and 4999 → 'Normal Order'
Display order_id, customer_id, order_amount, and risk_category
*/
SELECT order_id, customer_id, order_amount, CASE WHEN order_amount >= 5000						   THEN 'High Value Order'
                                                 WHEN order_amount >= 1 AND order_amount <= 4999   THEN 'Normal Order'
												 WHEN order_amount = 0                             THEN 'Zero Value Order'
																								   ELSE 'Negative Order'
																								   END AS risk_category
												 FROM orders
												 ORDER BY 3