-----------------------------------------------CROSS JOIN-------------------------------------------------------------------------------------------
---1. Write a SQL query to display all possible combinations of employees and departments using CROSS JOIN
SELECT 
e.emp_id										AS				[Employee ID]						,
e.emp_name										AS				[Employee Name]						,
d.dept_id										AS				[Department Id]						,
d.dept_name										AS				[Department Name]			
FROM Employees e
CROSS JOIN Departments d
ORDER BY 1
---2. Write a SQL query to display all possible combinations of customers and products using CROSS JOIN
SELECT 
c.customer_id									AS				[Customer ID]						,
c.customer_name									AS				[Customer Name]                     ,
p.product_id									AS				[Product ID]						,
p.product_name									AS				[Product Name]
FROM Customers c
CROSS JOIN products p
ORDER BY 1
---3. Write a SQL query to display all possible combinations of products and their categories using CROSS JOIN
SELECT 
p.product_id									AS				[Product ID]						,
p.product_name									AS				[Product Name]						,
c.category_id									AS				[category id]						,
c.category_name									AS				[Category name]
FROM products p
CROSS JOIN Categories  c
ORDER BY 1
---4. Write a SQL query to display employee names and product names for every possible employee-product combination
SELECT 
e.emp_id										AS				[Employee ID]						,
e.emp_name										AS				[Employee Name]						,
p.product_name									AS				[Product Name]
FROM Employees e
CROSS JOIN products p
ORDER BY 1
---5. Write a SQL query to display all possible combinations of employees and customers. Display employee ID, employee name, customer ID, and customer name
SELECT 
e.emp_id										AS				[Employee ID]						,
e.emp_name										AS				[Employee Name]						,
c.customer_id									AS				[Customer ID]						,
c.customer_name									AS				[Customer Name]
FROM Employees e
CROSS JOIN customers c
ORDER BY 1
---6. Write a SQL query to generate all possible combinations of products and payment modes (UPI, Cash, Credit Card, Debit Card, Net Banking).
SELECT 
p.product_id									AS				[Product ID]						,
p.product_name									AS				[Product Name]                      ,
p1.payment_mode									AS				[Payment Mode]
FROM products p
CROSS JOIN Payments1 p1
WHERE P1.payment_mode in ('UPI', 'Cash', 'Credit Card', 'Debit Card', 'Net Banking')
ORDER BY 1
---7. Write a SQL query to generate all possible combinations of departments and payment
SELECT 
d.dept_id										AS				[Department Id]							 ,
d.dept_name										AS				[Department Name]					     ,
p1.payment_id									AS				[Payment ID]							 ,
p1.payment_mode									AS				[Payment Mode]							 ,
p1.payment_status								AS				[Payment Status]
FROM Departments d
CROSS JOIN Payments1 p1
ORDER BY 1
---8. Write a SQL query to generate all possible combinations of products and customer. Display product name, category, customer city, and product price
SELECT 
P.product_name									AS				[Product Name]                            ,
P.category										AS				[Product Catgeory]						  ,
P.price											AS				[Product Price]							  ,
c.city											AS				[Customer City]
FROM Products p
CROSS JOIN customers c
ORDER BY 1
---9. Write a SQL query to generate all possible combinations of employees and departments. Display employee name, employee city, department name, and department ID
SELECT 
e.emp_name										AS				[Employee No]								,
e.city											AS				[Employee City]								,
d.dept_id										AS				[Department ID]								,
d.dept_name										AS				[Department Names]
FROM Employees e
CROSS JOIN Departments d
ORDER BY 1
---10. Write a SQL query to generate all possible combinations of products and payment modes. Display product name, product price, and payment mode
SELECT 
p.product_name									AS				[Product Name]								,
p.price											AS				[Product Price]								,
p1.payment_mode									AS				[Payment Mode]
FROM products p
CROSS JOIN Payments1 p1
ORDER BY 1

