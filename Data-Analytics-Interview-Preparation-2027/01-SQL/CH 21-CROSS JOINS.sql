-----------------------------------------------CROSS JOIN-------------------------------------------------------------------------------------------
---1. Write a SQL query to display all possible combinations of employees and departments using CROSS JOIN
SELECT 
e.emp_id                 AS      [Employee ID]				,
e.emp_name				 AS      [Employee Name]		    ,
e.department			 AS      [Employee Department]	    ,
e.salary				 AS      [Employee Salary]			,
e.city					 AS      [Employee City]			,
e.Hire_Date				 AS      [Employee Hire Date]		,
e.birth_date			 AS      [Employee Birth Date]		,
e.email					 AS      [Employee Email]			,
e.status				 AS      [Employee Status]			,
e.dept_id				 AS      [Employee Dept ID]			,
e.phone_number			 AS      [Employee Phone]			,
d.dept_id				 AS		 [Department ID]			,
d.dept_name				 AS		 [Department Name]
FROM Employees e
CROSS JOIN    Departments d
ORDER BY 1
---2. Write a SQL query to display all possible combinations of customers and products using CROSS JOIN
SELECT 
c.customer_id           AS      [Customer ID]				,
c.customer_name			AS      [Customer Name]				,
c.city					AS      [City]						,
p.product_id			AS      [Product ID]				,
p.product_name			AS      [Product Name]				,
p.category				AS      [Product Category]			,
p.price					AS      [Product Price]
FROM       customers c
CROSS JOIN products  p
ORDER BY 1
---3. Write a SQL query to display all possible combinations of products and their categories using CROSS JOIN
SELECT 
p.product_id           AS		[Product ID]                ,
p.product_name		   AS		[Product Name]				,
p.category			   AS		[Category]					,
p.price				   AS		[Price]						,
c.category_id		   AS		[Category ID]				,
c.category_name		   AS		[Category Name]
FROM products p
CROSS JOIN    Categories c
ORDER BY 1
---4. Write a SQL query to display employee names and product names for every possible employee-product combination
SELECT 
e.emp_id                 AS      [Employee ID]				,
e.emp_name				 AS      [Employee Name]		    ,
e.department			 AS      [Employee Department]	    ,
e.salary				 AS      [Employee Salary]			,
e.city					 AS      [Employee City]			,
e.Hire_Date				 AS      [Employee Hire Date]		,
e.birth_date			 AS      [Employee Birth Date]		,
e.email					 AS      [Employee Email]			,
e.status				 AS      [Employee Status]			,
e.dept_id				 AS      [Employee Dept ID]			,
e.phone_number			 AS      [Employee Phone]			,
p.product_id             AS		 [Product ID]               ,
p.product_name		     AS		 [Product Name]				,
p.category			     AS		 [Category]					,
p.price				     AS		 [Price]				
FROM Employees e
CROSS JOIN    products  p
ORDER BY 1
---5. Write a SQL query to display all possible combinations of employees and customers. Display employee ID, employee name, customer ID, and customer name
SELECT 
e.emp_id                 AS      [Employee ID]				,
e.emp_name				 AS      [Employee Name]		    ,
c.customer_id            AS      [Customer ID]				,
c.customer_name			 AS      [Customer Name]				
FROM Employees e
CROSS JOIN customers c
ORDER BY 1
---6. Write a SQL query to generate all possible combinations of products and payment modes (UPI, Cash, Credit Card, Debit Card, Net Banking).
SELECT 
p.product_id             AS		 [Product ID]               ,
p.product_name		     AS		 [Product Name]				,
p.category			     AS		 [Category]					,
p.price				     AS		 [Price]				    ,
p1.payment_id			 AS		 [Payment ID]				,
p1.payment_mode			 AS		 [Payment Mode]				,
p1.order_id				 AS		 [Order   ID]				,
p1.payment_status		 AS		 [Payment Status]
FROM products p
CROSS JOIN Payments1 p1
ORDER BY 1
---7. Write a SQL query to generate all possible combinations of departments and payment
SELECT 
d.dept_id				 AS		 [Department ID]			,
d.dept_name				 AS		 [Department Name]          ,
p1.payment_id			 AS		 [Payment ID]				,
p1.payment_mode			 AS		 [Payment Mode]				,
p1.order_id				 AS		 [Order   ID]				,
p1.payment_status		 AS		 [Payment Status]
FROM Departments d
CROSS JOIN    Payments1   p1
ORDER BY 1
---8. Write a SQL query to generate all possible combinations of products and customer. Display product name, category, customer city, and product price
SELECT 
p.product_name		     AS		 [Product Name]				,
p.category			     AS		 [Category]					,
p.price				     AS		 [Product Price]		    ,
c.city					 AS      [Customer City]						
FROM products p
CROSS JOIN    customers c
ORDER BY 1
---9. Write a SQL query to generate all possible combinations of employees and departments. Display employee name, employee city, department name, and department ID
SELECT 
e.emp_name				AS		 [Employee Name]			,
e.city					AS		 [Employee City]			,
d.dept_name				AS		 [Department Name]          ,
d.dept_id				AS		 [Department ID]			
FROM Employees  e
CROSS JOIN Departments d
ORDER BY 1
---10. Write a SQL query to generate all possible combinations of products and payment modes. Display product name, product price, and payment mode
SELECT 
p.product_id             AS		 [Product ID]               ,
p.product_name		     AS		 [Product Name]				,
p.category			     AS		 [Category]					,
p.price				     AS		 [Price]				    ,
p1.payment_id			 AS		 [Payment ID]				,
p1.payment_mode			 AS		 [Payment Mode]				,
p1.order_id				 AS		 [Order   ID]				,
p1.payment_status		 AS		 [Payment Status]
FROM products p
CROSS JOIN Payments1 p1
ORDER BY 1
