------------------------------------------------------CASE WHEN----------------------------------------------------------------------------------------
---1.	
/*
Using the Employees table, write a query to classify employees based on their salary:
- Salary greater than or equal to 100000 → 'High Salary'
- Salary between 60000 and 99999 → 'Medium Salary'
- Salary below 60000 → 'Low Salary'
- NULL salary → 'Not Available'
*/
SELECT *,CASE WHEN	salary >= 100000			          THEN    'High Salary' 
              WHEN  salary >= 60000  AND salary <= 99999  THEN    'Medium Salary'
              WHEN  salary >= 0      AND salary <  60000  THEN    'Low Salary'
                                                          ELSE    'Not Available'
                                                          END AS  Salary_Category
              FROM Employees ORDER BY salary
---2.
/*
Using the Employees table, write a query to display:
- Active → 'Currently Working'
- Inactive → 'Not Working'
- NULL status → 'Status Unknown'
Display employee name, status and the derived status description.
*/
SELECT *,CASE WHEN status = 'Active'    THEN    'Currently Working'
              WHEN status = 'Inactive'  THEN    'Not Working'
                                        ELSE    'Status Unknown'
                                        END  AS  Derieved_Status
              FROM Employees 
              ORDER BY status
---3.
/*
Using the Products table, classify products based on their price:
- Price greater than 50000 → 'Expensive'
- Price between 10000 and 50000 → 'Moderate'
- Price below 10000 → 'Affordable'
Display product name, price and price category.
*/
SELECT product_name,price, CASE WHEN price > 50000                     THEN 'Expensive'
                                WHEN price >= 10000 AND price <= 50000 THEN 'Moderate'
                                                                       ELSE 'Affordable'
                                                                       END AS price_category
                                FROM products
                                ORDER BY price
---4.
/*
Using the Employees table, classify employees based on their Hire_Date:
- Hired before 2023 → 'Experienced Employee'
- Hired during 2023 → 'Mid-Level Employee'
- Hired during 2024 or later → 'Recently Joined'
Display employee name, hire date and experience category
*/
SELECT emp_name, Hire_Date,CASE WHEN YEAR(Hire_Date) < '2023'   THEN    'Experienced Employee'
                                WHEN YEAR(Hire_Date) = '2023'   THEN    'Mid-Level Employee'
                                WHEN YEAR(Hire_Date) >= '2024'  THEN    'Recently Joined'
                                                                END AS  experience_category 
                                FROM Employees
                                ORDER BY Hire_Date
---5.
/*
Using the Employees table, calculate an additional bonus based on department:
- IT → 15% of salary
- HR → 10% of salary
- Finance → 12% of salary
- Marketing → 8% of salary
- Other departments → 5% of salary
Display employee name, department, salary and calculated bonus.
*/
SELECT emp_name,department,salary, CASE WHEN department = 'IT'          THEN (15/100.0)*salary  
                                        WHEN department = 'HR'          THEN (10/100.0)*salary 
                                        WHEN department = 'Finance'     THEN (12/100.0)*salary 
                                        WHEN department = 'Marketing'   THEN (8/100.0)*salary 
                                                                        ELSE (5/100.0)*salary 
                                                                        END AS Calculated_bonus
                                                                        FROM Employees 
                                                                        ORDER BY department
---6.
/*
Using the Customers and Orders tables, classify customers based on their total order amount:
- Total order amount greater than 10000 → 'Premium Customer'
- Between 5000 and 10000 → 'Regular Customer'
- Below 5000 → 'Low Value Customer'
Display customer name, total order amount and customer category.
*/
SELECT 
c.customer_name                          , 
SUM(o.order_amount) AS Total_order_amount, 
CASE WHEN SUM(o.order_amount) > 10000                                    THEN    'Premium Customer'
     WHEN SUM(o.order_amount) >= 5000 AND SUM(o.order_amount) <= 10000   THEN    'Regular Customer'
                                                                         ELSE    'Low Vaue Customer'
                                                                         END AS Customer_category
FROM customers c
JOIN orders    o
ON   c.customer_id = o.customer_id
GROUP BY c.customer_name
ORDER BY 2 DESC
---7.
/*
    Using the Employees table, write a query to identify employee records based on the following conditions:
- Missing department → 'Department Missing'
- Missing salary → 'Salary Missing'
- Missing email → 'Email Missing'
- All details available → 'Complete Record'
Display employee name and data quality status.
*/
SELECT emp_name, CASE WHEN department IS NULL   THEN 'Department Missing'
                      WHEN salary     IS NULL   THEN 'Salary Missing'
                      WHEN email      IS NULL   THEN 'Email Missing'
                                                ELSE 'Complete Record'
                                                END AS Data_quality_status
                      FROM Employees
                      ORDER BY department
---8.
/*
Using the Orders and Payments1 tables, classify orders based on payment status:
- Success → 'Payment Completed'
- Pending → 'Payment Awaiting'
- Failed → 'Payment Failed'
- No matching payment record → 'Payment Not Initiated'
Display order ID, order amount, payment status and payment classification.
*/
SELECT o.order_id,o.order_amount,p.payment_status, CASE WHEN p.payment_status = 'Success'  THEN  'Payment Completed'
                                                        WHEN p.payment_status = 'Pending'  THEN  'Payment Awaiting'
                                                        WHEN p.payment_status = 'Failed'   THEN  'Payment Failed'
                                                                                           ELSE  'Payment Not Initiated'
                                                                                           END AS Payment_classification
FROM Orders o
JOIN Payments1 p
ON   o.order_id = p.order_id
ORDER BY p.payment_status
---9.
/*
    Using the Orders table, classify each order based on its order amount:
- Amount greater than or equal to 3000 → 'High Value Order'
- Amount between 1500 and 2999 → 'Medium Value Order'
- Amount between 1 and 1499 → 'Low Value Order'
- Zero or negative amount → 'Invalid Order Amount'
Display order ID, customer ID, order amount and order category.
*/
SELECT order_id,customer_id,order_amount, CASE WHEN order_amount >= 3000                          THEN    'High Value Order'
                                               WHEN order_amount >= 1500 AND order_amount <= 2999 THEN 'Medium Value Order'
                                               WHEN order_amount >= 1    AND order_amount <= 1499 THEN 'Low Value Order'
                                                                                                  ELSE 'Invalid Order Amount'
                                                                                                  END  AS  order_category
                                               FROM orders
                                               ORDER BY order_amount
---10.
/*
Using the Employees table, classify employees based on their employment status and salary:
- Active employees with salary greater than or equal to 100000 → 'High Priority Employee'
- Active employees with salary below 100000 → 'Standard Employee'
- Inactive employees → 'Former Employee'
- Missing salary or status → 'Data Incomplete'
Display employee ID, employee name, salary, status and employee classification.
*/
SELECT emp_id, emp_name,salary,status,
CASE WHEN (status = 'Active'    AND     salary >= 100000)   THEN    'High Priority Employee' 
     WHEN (status = 'Active'    AND     salary < 100000)    THEN    'Standard Employee' 
     WHEN (status = 'Inactive')                             THEN    'Former Employee'
                                                            ELSE    'Data Incomplete'
                                                            END AS Employee_classification
                                                            FROM Employees
                                                            ORDER BY status,salary