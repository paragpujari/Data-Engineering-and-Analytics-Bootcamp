----------------------------------------------------------CASE WHEN------------------------------------------------------------------------------------------
---1.
/*
	Write a SQL query to display employee ID, employee name, salary, and a new column Salary_Category using CASE WHEN:
- Salary greater than or equal to 100000 → 'High Salary'
- Salary between 50000 and 99999 → 'Medium Salary'
- Salary below 50000 → 'Low Salary'
- NULL salary → 'Not Available'
*/
SELECT emp_id,emp_name,salary,
CASE WHEN salary >= 100000							THEN	'High Salary'	
	 WHEN salary >= 50000	AND salary <= 99999		THEN	'Medium Salary' 
	 WHEN salary < 50000							THEN	'Low Salary'
													ELSE    'Not Available'
													END AS Salary_Category
													FROM Employees
													ORDER BY salary
---2.
/*
	Display employee ID, employee name, status, and a new column Employment_Status:
- Active → 'Currently Working'
- Inactive → 'Not Working'
- NULL → 'Status Unknown'
*/
SELECT emp_id,emp_name,status,CASE WHEN status IN ('Active')	THEN	'Currently Working'
								   WHEN status IN ('Inactive')	THEN	'Not Working'
																ELSE    'Status Unknown'
																END AS Employment_Status
																FROM Employees 
																ORDER BY status
---3.
/*
	Display employee name, department, and a new column Department_Type:
- IT → 'Technical'
- HR → 'Human Resources'
- Finance → 'Financial'
- Marketing → 'Business'
- NULL → 'Unassigned'
*/
SELECT emp_name,department,CASE WHEN department = 'IT'	      THEN 'Technical'
								WHEN department = 'HR'	      THEN 'Human Resources'
								WHEN department = 'Finance'   THEN 'Financial'
								WHEN department = 'Marketing' THEN 'Business'
															  ELSE 'Unassigned'
															  END AS Department_Type
								FROM Employees 
								ORDER BY department
---4.
/*
	Display order ID, customer ID, order amount, and a new column Order_Category:
- Amount greater than 3000 → 'High Value'
- Amount between 1000 and 3000 → 'Medium Value'
- Amount between 0 and 999.99 → 'Low Value'
- Negative amount → 'Invalid Amount'
*/
SELECT order_id, customer_id,order_amount,CASE WHEN order_amount > 3000								 THEN	'High Value'
                                               WHEN order_amount >= 1000  AND order_amount <= 3000	 THEN	'Medium Value'
											   WHEN order_amount >= 0	  AND order_amount <= 999.99 THEN   'Low Value'
																						             ELSE   'Invalid Amount'
																									 END AS Order_Category
												FROM orders
												ORDER BY order_amount
---5.
/*
	Display product ID, product name, price, and a new column Price_Category:
- Price greater than 50000 → 'Premium'
- Price between 10000 and 50000 → 'Expensive'
- Price between 1000 and 9999 → 'Affordable'
- Price below 1000 → 'Budget'
*/
SELECT product_id,product_name,price,CASE WHEN price > 50000						THEN 'Premium'
										  WHEN price >= 10000	AND price <= 50000	THEN 'Expensive'	
										  WHEN price >= 1000    AND price <= 9999	THEN 'Affordable'
																					ELSE 'Budget'
																					END AS Price_Category
										  FROM products
										  ORDER BY price
---6.
/*
	Display employee name, birth date, and a new column Age_Group:
- Age below 25 → 'Young'
- Age between 25 and 30 → 'Early Career'
- Age between 31 and 40 → 'Experienced'
- Age above 40 → 'Senior'
Handle NULL birth dates appropriately
*/
;with cte as(
SELECT *,DATEDIFF(YEAR,birth_date,GETDATE()) AS Age FROM Employees
)
SELECT emp_name,birth_date,Age,CASE WHEN Age > 40					THEN	'Senior'
                                    WHEN Age >= 31 AND Age <= 40	THEN	'Experienced' 
									WHEN Age >= 25 AND Age <= 30    THEN	'Early Career'
									WHEN Age >= 0  AND Age < 25		THEN	'Young'
																	ELSE    'Unknown'
																	END AS  Age_Group
									FROM cte
									ORDER BY Age
---7.
/*
	Employee Salary and Department Classification

Display employee name, department, salary, and a new column Employee_Category:
- IT employees earning more than 120000 → 'High Paid IT'
- HR employees earning more than 50000 → 'High Paid HR'
- Finance employees earning more than 75000 → 'High Paid Finance'
- All other employees → 'Regular Employee'
*/
SELECT emp_name,department,salary,
CASE WHEN department IN ('IT')      AND salary > 120000	THEN	'High Paid IT'
     WHEN department IN ('HR')      AND salary > 50000	THEN	'High Paid HR'
	 WHEN department IN ('Finance') AND salary > 75000	THEN	'High Paid Finance'
														ELSE    'Regular Employee'
														END AS Employee_Category
FROM Employees ORDER BY department,salary
---8.
/*
	Display customer ID, order ID, order amount, and a new column Customer_Order_Type:
- Order amount greater than or equal to 3000 → 'Large Order'
- Order amount between 1000 and 2999.99 → 'Medium Order'
- Order amount below 1000 → 'Small Order'
- Negative order amount → 'Refund or Adjustment'
*/
SELECT customer_id,order_id,order_amount,
CASE WHEN order_amount >= 3000	THEN 'Large Order'	
	 WHEN order_amount >= 1000	AND order_amount < 3000		THEN  'Medium Order'
	 WHEN order_amount >= 0     AND order_amount < 1000		THEN  'Small Order'
															ELSE  'Refund or Adjustment'
															END AS Customer_Order_Type
FROM orders
ORDER BY order_amount
---9.
/*
	Display payment ID, order ID, payment mode, payment status, and a new column Payment_Category:
- Success → 'Completed Payment'
- Pending → 'Awaiting Confirmation'
- Failed → 'Payment Failed'
- Other or NULL status → 'Unknown Status'
*/
SELECT payment_id,order_id,payment_mode,payment_status,
CASE WHEN payment_status = 'Success'	THEN	'Completed Payment'
	 WHEN payment_status = 'Pending'	THEN	'Awaiting Confirmation'
	 WHEN payment_status = 'Failed'		THEN	'Payment Failed'
										ELSE    'Unknown Status'
										END AS Payment_Category
FROM Payments1
ORDER BY payment_status
---10.
/*
	Display employee ID, employee name, department, salary, email, and a new column Data_Quality_Status:
- Missing department and salary → 'Multiple Missing Fields'
- Missing department only → 'Department Missing'
- Missing salary only → 'Salary Missing'
- Missing email only → 'Email Missing'
- All fields available → 'Complete Record'
*/
SELECT emp_id,emp_name,department,salary,email,
CASE WHEN department IS NULL AND salary IS NULL										THEN	'Multiple Missing Fields'
	 WHEN department IS NULL AND salary IS NOT NULL AND email IS NOT NULL			THEN	'Department Missing'
	 WHEN salary     IS NULL AND department IS NOT NULL AND email IS NOT NULL		THEN	'Salary Missing'
	 WHEN email      IS NULL AND department IS NOT NULL AND salary IS NOT NULL		THEN    'Email Missing'
													ELSE    'Complete Record'
													END AS Data_Quality_Status
													FROM Employees
												    ORDER BY department,salary,email
---11.
/*
	The finance team wants to identify orders based on their payment status.

Display order ID, customer ID, order amount, payment mode, payment status, and a new column Reconciliation_Status:
- Successful payment with positive order amount → 'Reconciled'
- Successful payment with negative order amount → 'Refund Review Required'
- Pending payment → 'Payment Follow-up'
- Failed payment → 'Payment Failed'
- No matching payment record → 'Payment Not Found'
*/
SELECT o.order_id, o.customer_id,o.order_amount, p.payment_mode, p.payment_status,
CASE WHEN p.payment_status = 'Success'	AND o.order_amount > 0	THEN	'Reconciled'
     WHEN p.payment_status = 'Success'	AND o.order_amount < 0	THEN	'Refund Review Required'
	 WHEN p.payment_status = 'Pending'							THEN	'Payment Follow-up'
	 WHEN p.payment_status = 'Failed'							THEN	'Payment Failed'
																ELSE    'Payment Not Found'
																END AS  Reconciliation_Status
FROM orders o
LEFT JOIN Payments1 p
ON   o.order_id = p.order_id
ORDER BY P.payment_status , o.order_amount
---12.
/*
The HR analytics team wants to identify employees who may require compensation review.

Display employee ID, employee name, department, salary, and a new column Compensation_Risk:
- IT salary greater than 150000 → 'High Compensation'
- IT salary between 100000 and 150000 → 'Competitive Compensation'
- HR salary below 50000 → 'Low Compensation'
- Finance salary below 75000 → 'Compensation Review'
- Missing salary → 'Salary Data Missing'
- All other cases → 'Normal Compensation'
*/
SELECT 
emp_id										,
emp_name									,
department									,
salary										,
CASE WHEN department IN ('IT')		  AND  salary > 150000							    THEN	'High Compensation'
	 WHEN department IN ('IT')		  AND  salary >= 100000 AND salary <= 150000		THEN    'Competitive Compensation'
	 WHEN department IN ('HR')		  AND  salary < 50000  							    THEN	'Low Compensation'
	 WHEN department IN ('Finance')	  AND  salary < 75000  							    THEN	'Compensation Review'
	 WHEN salary IS NULL																THEN	'Salary Data Missing'
																						ELSE    'Normal Compensation'
																						END AS Compensation_Risk
FROM Employees ORDER BY department,salary
---13.
/*
	The business team wants to classify customers based on individual order values.

Display customer ID, order ID, order date, order amount, and a new column Business_Segment:
- Order amount greater than or equal to 4000 → 'Platinum'
- Order amount between 2000 and 3999.99 → 'Gold'
- Order amount between 1000 and 1999.99 → 'Silver'
- Order amount below 1000 → 'Bronze'
- Negative order amount → 'Refund Transaction'
*/
SELECT 
customer_id												,
order_id												,
order_date												,
order_amount											,
CASE WHEN order_amount >= 4000		                    THEN 'Platinum'
	 WHEN order_amount >= 2000 AND order_amount < 4000	THEN 'Gold'
	 WHEN order_amount >= 1000 AND order_amount < 2000	THEN 'Silver'
	 WHEN order_amount >= 0    AND order_amount < 1000	THEN 'Bronze'
														ELSE 'Refund Transaction'
														END AS Business_Segment
FROM orders ORDER BY order_amount
---14.
/*
	The payment operations team wants to monitor payment transactions.

Display payment ID, order ID, payment mode, payment status, and a new column Payment_Alert:
- UPI + Success → 'UPI Completed'
- Credit Card + Pending → 'Credit Card Follow-up'
- Debit Card + Pending → 'Debit Card Follow-up'
- Net Banking + Failed → 'Net Banking Failure'
- Cash + Success → 'Cash Payment Completed'
- All other combinations → 'Other Payment Scenario'
*/
SELECT 
payment_ID			,
order_id			,
payment_mode		,
payment_status		,
CASE WHEN payment_mode = 'UPI'			AND payment_status = 'Success'		THEN	'UPI Completed'
     WHEN payment_mode = 'Credit Card'	AND payment_status = 'Pending'		THEN	'Credit Card Follow-up'
	 WHEN payment_mode = 'Debit Card'	AND payment_status = 'Pending'		THEN	'Debit  Card Follow-up'
	 WHEN payment_mode = 'Net Banking'	AND payment_status = 'Failed'		THEN	'Net Banking Failure'
	 WHEN payment_mode = 'Cash'			AND payment_status = 'Success'		THEN	'Cash Payment Completed'
																			ELSE    'Other Payment Scenario'
																			END AS   Payment_Alert
FROM Payments1
ORDER BY payment_mode,payment_status
---15.
/*
	The HR department wants to categorize employees based on their hiring year and employment status.

Display employee ID, employee name, department, hire date, status, and a new column Workforce_Category:
- Active employees hired before 2023 → 'Experienced Active Employee'
- Active employees hired during 2023 → '2023 Active Employee'
- Active employees hired during 2024 or later → 'Recently Joined Active Employee'
- Inactive employees → 'Former Employee'
- Missing hire date → 'Hiring Date Missing'
- All other cases → 'Unclassified'
*/
SELECT emp_id,emp_name,department,Hire_Date,status,
CASE	WHEN    Hire_Date IS NULL										THEN	'Hiring Date Missing'
		WHEN	status IN ('Active')	AND YEAR(Hire_Date) < 2023		THEN	'Experienced Active Employee'
		WHEN	status IN ('Active')	AND YEAR(Hire_Date) = 2023		THEN	'2023 Active Employee'
		WHEN	status IN ('Active')	AND YEAR(Hire_Date) >= 2024		THEN	'Recently Joined Active Employee'
		WHEN	status IN ('Inactive')	AND Hire_Date IS NOT NULL		THEN	'Former Employee'
																		ELSE    'Unclassified'
																		END  AS  Workforce_Category

FROM Employees
ORDER BY status,Hire_Date