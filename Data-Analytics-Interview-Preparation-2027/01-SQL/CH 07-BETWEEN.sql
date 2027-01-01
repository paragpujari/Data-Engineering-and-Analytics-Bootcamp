-----------------------------------------------IN BETWEEN LIKE-------------------------------------------------------------------------------------
---1.	Write a SQL query to retrieve employees who belong to the IT, HR, or Finance departments
SELECT * FROM Employees WHERE department IN ('IT','HR','Finance') 
---2.	Write a SQL query to retrieve customers who belong to Bangalore, Mumbai, Delhi, or Pune
SELECT * FROM customers WHERE city IN ('Bangalore','Mumbai','Delhi','Pune')
---3.	Write a SQL query to retrieve products whose categories are Electronics, Furniture, or Appliances
SELECT * FROM products WHERE category IN ('Electronics', 'Furniture','Appliances') 
---4.	Write a SQL query to retrieve employees whose salaries are ₹50,000, ₹60,000, ₹75,000, or ₹85,000
SELECT * FROM Employees WHERE salary IN (50000, 60000, 75000, 85000) 
---5.	Write a SQL query to retrieve orders placed by customers with customer IDs 101, 102, 105, or 108
SELECT * FROM orders WHERE customer_id IN (101,102,105,108)
---6.	Write a SQL query to retrieve payments whose payment modes are UPI, Cash, or Credit Card
SELECT * FROM Payments1 WHERE payment_mode IN ('UPI','Cash','Credit Card')
---7.	Write a SQL query to retrieve employees who belong to the IT or Finance departments and are located in Bangalore, Pune, or Delhi
SELECT * FROM Employees WHERE department IN ('IT','Finance') AND city IN ('Bangalore','Pune','Delhi')
---8.	Write a SQL query to retrieve products that belong to Electronics or Furniture categories and have prices of ₹2,887.50, ₹7,000, or ₹8,500
SELECT * FROM products WHERE category IN ('Electronics','Furniture') AND price IN (2887.50, 7000, 8500) ORDER BY category ASC, price DESC
---9.	An organization wants to identify employees working in its priority departments: IT, Finance, and Marketing. Write a SQL query to retrieve all such employees
SELECT * FROM Employees WHERE department IN ('IT','Finance','Marketing') 
---10.	An e-commerce company wants to analyze successful payments made through UPI, Cash, or Credit Card. Write a SQL query to retrieve such payment records
SELECT * FROM Payments1 WHERE payment_status = 'Success' AND payment_mode IN ('UPI','Cash','Credit Card')

---11.	Write a SQL query to retrieve employees whose salaries are between ₹50,000 and ₹1,00,000
SELECT * FROM Employees WHERE salary BETWEEN 50000 AND 100000 
---12.	Write a SQL query to retrieve orders placed between 2026-06-01 and 2026-06-30
SELECT * FROM orders WHERE order_date BETWEEN '2026-06-01' AND '2026-06-30' 
---13.	Write a SQL query to retrieve products whose prices are between ₹1,000 and ₹10,000
SELECT * FROM products WHERE price BETWEEN 1000 AND 10000 
---14.	Write a SQL query to retrieve employees whose birth dates are between 1995-01-01 and 1997-12-31
SELECT * FROM Employees WHERE birth_date BETWEEN '1995-01-01' AND '1997-12-31' 
---15.	Write a SQL query to retrieve orders whose order amounts are between ₹1,000 and ₹3,000
SELECT * FROM orders WHERE order_amount BETWEEN 1000 AND 3000 
---16.	Write a SQL query to retrieve employees hired between 2023-01-01 and 2023-12-31
SELECT * FROM Employees WHERE Hire_Date BETWEEN '2023-01-01' AND '2023-12-31'
---17.	Write a SQL query to retrieve employees whose salaries are between ₹1,00,000 and ₹1,80,000 and whose hire dates are between 2026-01-01 and 2026-12-31
SELECT * FROM Employees WHERE salary BETWEEN 100000 AND 180000 AND Hire_Date BETWEEN '2026-01-01' AND '2026-12-31' 
---18.	Write a SQL query to retrieve orders placed between 2026-06-01 and 2026-07-31 with order amounts between ₹500 and ₹5,000
SELECT * FROM orders WHERE order_date BETWEEN '2026-06-01' AND '2026-07-31'  AND order_amount BETWEEN 500 AND 5000 
---19.	An HR department wants to identify employees born within a specific age-group range. Retrieve employees whose birth dates are between 1992-01-01 and 1998-12-31
SELECT * FROM Employees WHERE birth_date BETWEEN '1992-01-01' AND '1998-12-31' 
---20.	An e-commerce company wants to analyze orders received during June 2026 with order values between ₹1,500 and ₹5,000. Write a SQL query to retrieve these orders
SELECT * FROM orders WHERE order_date BETWEEN '2026-06-01' AND '2026-06-30' AND order_amount BETWEEN 1500 AND 5000 

---21.	Write a SQL query to retrieve employees whose names start with the letter 'A'
SELECT * FROM Employees WHERE emp_name LIKE 'A%'
---22.	Write a SQL query to retrieve customers whose names end with the letter 'a'
SELECT * FROM customers WHERE customer_name LIKE '%a'
---23.	Write a SQL query to retrieve employees whose names contain the substring 'an'
SELECT * FROM Employees WHERE emp_name LIKE '%an%'
---24.	Write a SQL query to retrieve employees whose email addresses end with gmail.com
SELECT * FROM Employees WHERE email LIKE '%gmail.com'
---25.	Write a SQL query to retrieve customers whose cities start with the letter 'B'
SELECT * FROM customers WHERE city LIKE 'B%'
---26.	Write a SQL query to retrieve products whose names contain the word 'Book'
SELECT * FROM products WHERE product_name LIKE '%Book%'
---27.	Write a SQL query to retrieve employees whose names start with 'A' and whose email addresses end with example.com
SELECT * FROM Employees WHERE emp_name LIKE 'A%' AND email LIKE '%example.com'
---28.	Write a SQL query to retrieve employees whose email addresses contain the substring 'sharma'
SELECT * FROM Employees WHERE email LIKE '%sharma%'
---29.	An HR department wants to identify employees whose email addresses belong to the company's official email domain example.com. Write a SQL query to retrieve those employees
SELECT * FROM Employees WHERE email LIKE '%example.com%'
---30.	An e-commerce company wants to identify products whose names contain either 'Phone', 'Laptop', or 'Printer' as part of a product search. Write a SQL query to retrieve matching products using the LIKE operator
SELECT * FROM products WHERE product_name LIKE '%Phone%' OR product_name LIKE '%Laptop%' OR product_name LIKE '%Printer%' 

--------------------------------------------Company Oriented Preparation--------------------------------------------------------------------------
---1. Write a SQL query to retrieve all employees who belong to either the IT, HR, or Finance departments using the IN operator
SELECT * FROM Employees WHERE department IN ('IT','HR','Finance') ORDER BY salary
---2. Write a SQL query to retrieve employees whose salary is between ₹50,000 and ₹1,20,000 using the BETWEEN operator
SELECT * FROM Employees WHERE salary BETWEEN 50000 AND 120000 ORDER BY salary
---3. Write a SQL query to retrieve customers whose names start with the letter 'A' using the LIKE operator
SELECT * FROM customers WHERE customer_name LIKE 'A%' ORDER BY customer_name
---4. Write a SQL query to retrieve employees who belong to Delhi, Mumbai, Bangalore, or Pune using the IN operator
SELECT * FROM Employees WHERE city IN ('Delhi', 'Mumbai', 'Bangalore','Pune') ORDER BY salary
---5. Write a SQL query to retrieve products whose prices are between ₹1,000 and ₹15,000 using the BETWEEN operator
SELECT * FROM products WHERE price BETWEEN 1000 AND 15000 ORDER BY price
---6. Write a SQL query to retrieve employees whose email addresses end with gmail.com using the LIKE operator
SELECT * FROM Employees WHERE email LIKE '%gmail.com'
---7. 
/*
	Write a SQL query to retrieve customers whose names:
- Start with 'A'.
- Contain the letter 'a' as the second character.
- End with 'n'
*/
SELECT * FROM customers WHERE customer_name LIKE 'Aa%n' ORDER BY 1
---8. 
/*
	Write a SQL query to retrieve orders where:
- The order amount is between ₹500 and ₹3,000.
- The customer ID belongs to 101, 102, 103, or 104
*/
SELECT * FROM orders WHERE (order_amount BETWEEN 500 AND 3000) AND (customer_id IN (101,102,103,104)) ORDER BY 1
---9.
/*
	An e-commerce application needs to identify products belonging to specific categories and within a specified price range.

Write a SQL query to retrieve products where:
- Category is either Electronics, Furniture, or Appliances.
- Product price is between ₹5,000 and ₹40,000
*/
SELECT * FROM products WHERE (category IN ('Electronics', 'Furniture','Appliances')) AND price BETWEEN 5000 AND 40000 ORDER BY 1
---10.
/*
	Write a SQL query to retrieve employees where:
- Employee names start with 'A' or 'S'.
- Department belongs to IT, HR, or Finance.
- Salary is between ₹50,000 and ₹1,50,000
*/
SELECT * FROM Employees WHERE (emp_name LIKE 'A%' OR emp_name LIKE 'S%') AND department IN ('IT','HR','Finance') AND salary BETWEEN 50000 AND 150000 ORDER BY 1

---11. Write a SQL query to display employees whose salary is between 50000 and 100000
SELECT * FROM Employees WHERE salary BETWEEN 50000 AND 100000 ORDER BY salary
---12. Write a SQL query to display employees whose salary is between 100000 and 150000
SELECT * FROM Employees WHERE salary BETWEEN 100000 AND 150000 ORDER BY salary
---13. Write a SQL query to display employees whose Hire_Date is between '2023-01-01' and '2023-06-30'
SELECT * FROM Employees WHERE Hire_Date BETWEEN '2023-01-01' AND '2023-06-30' ORDER BY Hire_Date
---14. Write a SQL query to display employees whose birth_date is between '1993-01-01' and '1997-12-31'
SELECT * FROM Employees WHERE birth_date BETWEEN '1993-01-01' AND '1997-12-31' ORDER BY birth_date
---15. Write a SQL query to display employees whose emp_id is between 5 and 12
SELECT * FROM Employees WHERE emp_id BETWEEN 5 AND 12 ORDER BY emp_id
