------------------------------------------------------SET OPERATIONS---------------------------------------------------------------------------------
---1.	Write an SQL query to combine all employee names from the Employees table and customer names from the Customers table into a single result without duplicate names
SELECT emp_name      AS name FROM Employees
UNION
SELECT customer_name AS name FROM customers
ORDER BY 1
---2.	Write an SQL query to display all cities from the Employees table and Customers table, ensuring that duplicate city names appear only once
SELECT city   AS    City    FROM Employees
UNION 
SELECT city   AS    City    FROM customers
ORDER BY 1
---3.	Write an SQL query to combine all department names from the Departments table and product categories from the Products table into a single list, including duplicate values
SELECT dept_name   AS  Name  FROM Departments
UNION ALL
SELECT category    AS  Name FROM products
ORDER BY 1
---4.	Write an SQL query to combine employee names and customer names into a single result using UNION ALL. Ensure that duplicate names are retained
SELECT emp_name       AS   Name FROM Employees
UNION ALL
SELECT customer_name  AS  Name FROM customers
ORDER BY 1 
---5.	Write an SQL query to retrieve all unique city names from both Employees and Customers, but exclude duplicate cities from the final result.
SELECT DISTINCT city AS Unique_city_name FROM Employees
UNION 
SELECT DISTINCT city AS Unique_city_name FROM customers
ORDER BY 1
---6.	Write an SQL query to combine employee IDs and customer IDs into a single column using UNION ALL. Retain all duplicate IDs
SELECT emp_id       AS   ID FROM Employees
UNION ALL
SELECT customer_id  AS   ID FROM customers
ORDER BY 1
---7.	Write an SQL query to combine employee department IDs from Employees and department IDs from Departments into a single result without duplicate department IDs.
SELECT dept_id  AS   ID FROM Employees
UNION
SELECT dept_id  AS   ID FROM Departments
ORDER BY 1
---8.	A company wants to generate a unified contact list containing employee names and customer names. Write an SQL query using UNION ALL to combine both lists while retaining all records, including duplicates
SELECT emp_name       AS   Names FROM Employees
UNION ALL
SELECT customer_name  AS  Names FROM customers
ORDER BY 1
---9.	A business maintains product categories and employee departments separately. Write an SQL query to generate a consolidated list of all department names and product categories without duplicate values
SELECT dept_name    AS   Name FROM Departments
UNION
SELECT category     AS   Name FROM products
ORDER BY 1
---10.	A company wants to generate a transaction activity report by combining order IDs from Orders and order IDs from Payments1. Use UNION ALL to retain every record, including order IDs that appear in both tables
SELECT order_id  AS  ID FROM orders
UNION ALL
SELECT order_id  AS  ID FROM Payments1
ORDER BY 1


