----------------------------------------------------------SELF JOINS-----------------------------------------------------------------------------
/*
	1.  Find all pairs of employees who work in the same department.
			- Display Employee_Name, Department, and Matching_Employee_Name.
			- Avoid matching an employee with themselves.
			- Avoid duplicate pairs.
*/
SELECT 
a.Emp_Name						AS				Employee_Name							,
a.Department					AS				Department								,
b.Emp_Name						AS				Matching_Employee_Name
FROM Employees_Dataa a
JOIN Employees_Dataa b
ON   a.Department  = b.Department
AND  a.Emp_Name   <> b.Emp_Name
AND  a.Emp_ID     <  b.Emp_ID
ORDER BY 1
/*
	2.  Find all customers who belong to the same city.
		- Display Customer_Name, City, and Matching_Customer_Name.
		- Exclude self-matching records.
		- Display each pair only once.
*/
SELECT 
c1.Customer_Name					AS				Customer_Name					,
c1.city								AS				City							,
c2.Customer_Name					AS				Matching_Customer_Name
FROM Customers_Dataa c1
JOIN Customers_Dataa c2
ON   c1.city = c2.city
AND  c1.Customer_Name <> c2.Customer_Name
AND   c1.Customer_ID < c2.Customer_ID
ORDER BY 1
/*
	3.   Find employees who have the same salary.
			- Display Emp_Name, Salary, and Matching_Employee_Name.
			- Do not compare an employee with themselves.
			- Avoid duplicate pairs.
*/
SELECT 
e1.Emp_Name						AS			Emp_Name						,
e1.Salary						AS			Salary							,
e2.Emp_Name						AS			Matching_Employee_Name
FROM Employees_Dataa e1
JOIN Employees_Dataa e2
ON	 e1.salary = e2.salary
AND	 e1.Emp_Name <> e2.Emp_Name
AND	 e1.Emp_ID < e2.Emp_ID
ORDER BY 1
/*
	4.  Find all products belonging to the same category.
			- Display Product_Name, Category, and Matching_Product_Name.
			- Exclude self-matching records.
			- Avoid duplicate pairs
*/
SELECT 
p1.Product_Name							AS			[Product Name]					,
p1.Category								AS			[Category]						,
p2.Product_Name							AS			[Matching Product Name]
FROM Products_Dataa p1
JOIN Products_Dataa p2
ON	 p1.category = p2.category
AND	 p1.Product_Name <> p2.Product_Name
AND	 p1.Product_ID   <  p2.Product_ID
ORDER BY 1
/*

	5.  Find students who scored the same marks.
		- Display Student_Name, Marks, and Matching_Student_Name.
		- Exclude self-matching records.
		- Display each pair only once.
*/
SELECT 
s1.Student_Name						AS			[Student Name]					,
s1.Marks							AS			[Marks]							,
s2.Student_Name						AS			[Matching Student Name]
FROM Students_Dataa s1
JOIN Students_Dataa s2
ON	 s1.Marks = s2.Marks
AND	 s1.Student_Name <> s2.Student_Name
AND	 s1.Student_ID   <  s2.Student_ID
ORDER BY 1
/*
	6.   Find employees whose salary is greater than another employee's salary in the same department.
			- Display Employee_Name, Department, Employee_Salary, and Other_Employee_Name.
			- Display Other_Employee_Salary.
			- Compare employees within the same department only.
*/
SELECT 
e1.Emp_Name						AS			[Employee Name]							,
e1.Department					AS			[Department]							,
e1.Salary						AS			[Employee Salary]						,
e2.Emp_Name						AS			[Other Employee Name]					,
e2.Salary						AS			[Other Employee Salary]
FROM Employees_Dataa e1
JOIN Employees_Dataa e2
ON	 e1.Department = e2.Department
AND  e1.Salary > e2.Salary
ORDER BY 2
/*
	7.   Find customers who have the same city but different email addresses.
			- Display Customer_Name, City, and Matching_Customer_Name.
			- Display both email addresses.
			- Avoid duplicate pairs.
*/
SELECT 
c1.Customer_Name					AS			[Customer Name]						,
c1.city								AS			[City]								,
c2.Customer_Name					AS			[Matching Customer Name]			,
c1.email							AS			[Original Email]					,
c2.email							AS			[Matching Email]
FROM Customers_Dataa c1
JOIN Customers_Dataa c2
ON	 c1.city = c2.city
AND  c1.Email <> c2.Email
AND	 c1.Customer_ID < c2.Customer_ID
ORDER BY 1
/*
	8.   Find products whose price is greater than another product's price in the same category.
			- Display Product_Name, Category, Product_Price, and Matching_Product_Name.
			- Display Matching_Product_Price.
			- Compare products within the same category only.
*/
SELECT 
p1.Product_Name						AS     [Product Name]							,
p1.Category							AS	   [Category]								,
p1.Price							AS	   [Product Price]							,
p2.Product_Name						AS	   [Matching Product Name]					,
p2.Price							AS	   [Matching Product Price]
FROM Products_Dataa p1
JOIN Products_Dataa p2
ON	 p1.Category = p2.Category
AND  p1.Price    > p2.Price
ORDER BY 2
/*
	9.  Find students who belong to the same city and have higher marks than another student.
		- Display Student_Name, City, Marks, and Matching_Student_Name.
		- Display Matching_Student_Marks.
		- Compare students from the same city only.
*/
SELECT 
s1.Student_Name						AS			[Student Name]						,
s1.City								AS			[City]								,
s1.Marks							AS			[Marks]								,
s2.Student_Name						AS			[Matching Student Name]				,
s2.Marks							AS			[Matching Student Marks]
FROM Students_Dataa s1
JOIN Students_Dataa s2
ON	 s1.city = s2.city
AND  s1.Marks > s2.Marks
ORDER BY 2
/*
10.   Display each employee's name along with their manager's name.
		- Use the Employees table.
		- Display Employee_Name, Employee_Department, and Manager_Name.
		- Include employees who do not have a manager.
		- Use a SELF JOIN.


*/
SELECT 
a.Emp_Name					AS		[Employee Name]						,
a.Department				AS		[Employee Department]				,
b.Emp_Name					AS		[Manager Name]
FROM Employees_Dataa a
LEFT JOIN Employees_Dataa b
ON   a.Manager_ID = b.Emp_ID
ORDER BY 1