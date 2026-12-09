-------------------------------------------------DML-----------------------------------------------------------------------------------
---1.	
/*
Write an SQL query to insert a new employee into the Employees table with the following details:
- emp_id: 16
- emp_name: Karthikeyan
- department: IT
- salary: 180000
- city: Hyderabad
- Hire_Date: 2026-11-01
- birth_date: 1998-05-15
- email: karthikeyan@example.com
- status: Active
- dept_id: 101
*/
INSERT INTO Employees(
emp_id                      ,
emp_name		            ,
department		            ,
salary			            ,
city			            ,
Hire_Date		            ,
birth_date		            ,
email			            ,
status			            ,
dept_id			            
)				            
VALUES(			            
'16'			            ,
'Karthikeyan'               ,
'IT'			            ,
180000                      ,
'Hyderabad'                 ,
'2026-11-01'                ,
'1998-05-15'                ,
'karthikeyan@example.com'   ,
'Active'                    ,
'101'
);
SELECT * FROM Employees ORDER BY emp_id
---2.
/*
Write an SQL query to insert the following three new customers into the customers table in a single INSERT statement.
customer_id	customer_name	city
127	Aditya	Hyderabad
128	Meera	Chennai
129	Varun	Pune
*/
INSERT INTO customers(customer_id,	customer_name,	city) VALUES(127,	'Aditya',	'Hyderabad')
INSERT INTO customers(customer_id,	customer_name,	city) VALUES(128,	'Meera',	'Chennai')
INSERT INTO customers(customer_id,	customer_name,	city) VALUES(129,	'Varun',	'Pune')

SELECT * FROM customers ORDER BY customer_id
---3. Write an SQL query to update the salary of employee Amit to ₹135,000 in the Employees table
UPDATE x
SET    x.salary = 135000
FROM Employees x
WHERE x.emp_name = 'Amit'

SELECT * FROM Employees x WHERE x.emp_name = 'Amit'
---4. 
/*
Write an SQL query to update the department, salary and city of employee Rahul as follows:
- department: Finance
- salary: 75000
- city: Hyderabad
*/

UPDATE x 
SET    x.department = 'Finance' ,
       x.salary     = 75000     ,
       x.city       = 'Hyderabad'
FROM Employees x 
WHERE x.emp_name = 'Rahul'

SELECT * FROM Employees x WHERE x.emp_name = 'Rahul'

---5.   Write an SQL query to increase the salary of all employees belonging to the IT department by 10%

UPDATE x 
SET    x.salary = x.salary * 1.10
FROM Employees x 
WHERE x.department = 'IT'

SELECT * FROM Employees WHERE department = 'IT' ORDER BY salary

---6.   Write an SQL query to delete all customers whose city is 'Bhopal' from the customers table
DELETE  FROM customers WHERE city = 'Bhopal'

SELECT * FROM customers ORDER BY customer_id

---7.
/*
Write an SQL query to insert a new record into the Payments1 table with the following details:
- payment_id: 513
- order_id: 420
- payment_mode: UPI
- payment_status: Success
*/
INSERT INTO Payments1(payment_id,order_id,payment_mode,payment_status) VALUES(513,420,'UPI','Success');

SELECT * FROM Payments1 ORDER BY payment_id
---8.
/*
An organization wants to provide a 15% salary increment to all active employees belonging to the IT department whose current salary is below ₹150,000.

Write an SQL query to update their salaries.
*/
SELECT * FROM Employees x WHERE x.status = 'Active' AND x.department = 'IT'  AND x.salary < 150000 
UPDATE x 
SET    x.salary = x.salary * 1.15
FROM Employees x 
WHERE x.status = 'Active' AND x.department = 'IT' AND x.salary < 150000 

SELECT * FROM Employees x WHERE x.status = 'Active' AND x.department = 'IT' AND x.salary < 150000 
---9.
/*
Due to a data-cleaning requirement, the organization wants to delete all orders having a negative order_amount from the Orders table.

Write an SQL query to perform this operation
*/
DELETE FROM orders WHERE order_amount < 0

SELECT * FROM orders x ORDER BY x.order_id

---10.  A company has received a new order from customer Alice (customer_id = 101).
/*
Write an SQL query to insert the following order into the Orders table:
- order_id: 421
- customer_id: 101
- order_date: 2026-12-09
- order_amount: 6500.00
*/

insert into orders(
order_id           ,
customer_id        ,
order_date         ,
order_amount
)VALUES(
421,
101,
'2026-12-09',
'6500.00'
)
SELECT * FROM orders ORDER BY order_id