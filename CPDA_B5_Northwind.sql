/* IMPORTANT INSTRUCTIONS FOR LEARNERS

DO NOT CHANGE THE ORDER OF COLUMNS.
YOUR QUERY SHOULD DISPLAY COLUMNS IN THE SAME ORDER AS MENTIONED IN ALL QUESTIONS.
YOU CAN FIND THE ORDER OF COLUMNS IN QUESTION TEMPLATE SECTION OF EACH QUESTION.
USE ALIASING AS MENTIONED IN QUESTION TEMPLATE FOR ALL COLUMNS
DO NOT CHANGE COLUMN NAMES*/
-- Question 1 (Marks: 2) -- Objective: Retrieve data using basic SELECT statements -- List the names of all customers in the database. -- Question Template: Display CustomerName Column

SELECT 
    CustomerName
FROM
    northwind.customers;

-- Question 2 (Marks: 2) -- Objective: Apply filtering using the WHERE clause -- Retrieve the names and prices of all products that cost less than $15. -- Question Template: Display ProductName Column

SELECT 
    ProductName
FROM
    northwind.products
WHERE
    Price < 15;

-- Question 3 (Marks: 2) -- Objective: Use SELECT to extract multiple fields -- Display all employees first and last names. -- Question Template: Display FirstName, LastName Columns

SELECT 
    FirstName, LastName
FROM
    northwind.employees;

-- Question 4 (Marks: 2) -- Objective: Filter data using a function on date values -- List all orders placed in the year 1997. -- Question Template: Display OrderID, OrderDate Columns

SELECT 
    OrderID, OrderDate
FROM
    northwind.orders
WHERE
    YEAR(OrderDate) = 1997;

-- Question 5 (Marks: 2) -- Objective: Apply numeric filters -- List all products that have a price greater than $50. -- Question Template: Display ProductName, Price Column

SELECT 
    ProductName, Price
FROM
    northwind.products
WHERE
    Price > 50;

-- Question 6 (Marks: 3) -- Objective: Perform multi-table JOIN operations -- Show the names of customers and the names of the employees who handled their orders. -- Question Template: Display CustomerName, FirstName, LastName Columns

SELECT 
    c.CustomerName, e.FirstName, e.LastName
FROM
    northwind.orders o
        LEFT JOIN
    northwind.customers c ON c.CustomerID = o.CustomerID
        LEFT JOIN
    northwind.employees e ON e.EmployeeID = o.EmployeeID;

-- Question 7 (Marks: 3) -- Objective: Use GROUP BY for aggregation -- List each country along with the number of customers from that country. -- Question Template: Display Country, CustomerCount Columns

SELECT 
    Country, COUNT(CustomerID) AS CustomerCount
FROM
    northwind.customers
GROUP BY Country;

-- Question 8 (Marks: 3) -- Objective: Group data by a foreign key relationship and apply aggregation -- Find the average price of products grouped by category. -- Question Template: Display CategoryName, AvgPrice Columns

SELECT 
    C.CategoryName, AVG(Price) AS AvgPrice
FROM
    northwind.products p
        JOIN
    northwind.categories c ON c.CategoryID = p.CategoryID
GROUP BY c.CategoryName;

-- Question 9 (Marks: 3) -- Objective: Use aggregation to count records per group -- Show the number of orders handled by each employee. -- Question Template: Display EmployeeID, OrderCount Columns

SELECT 
    EmployeeID, COUNT(OrderID) AS OrderCount
FROM
    northwind.orders
GROUP BY EmployeeID
ORDER BY EmployeeID;

-- Question 10 (Marks: 3) -- Objective: Filter results using values from a joined table -- List the names of products supplied by "Exotic Liquids". -- Question Template: Display ProductName Column

SELECT 
    p.ProductName
FROM
    northwind.products p
        JOIN
    northwind.suppliers s ON s.SupplierID = p.SupplierID
WHERE
    s.SupplierName = 'Exotic Liquids';

-- Question 11 (Marks: 5) -- Objective: Rank records using aggregation and sort -- List the top 3 most ordered products (by quantity). -- Question Template: Display ProductID, TotalOrdered Columns

With RankOrder as ( Select ProductID, Sum(Quantity) as TotalOrdered, Rank () over (order by Sum(Quantity) desc) as OrderRank from northwind.orderdetails group by ProductID)

Select ProductID, TotalOrdered from RankOrder where OrderRank <= 3 order by TotalOrdered desc;

-- Question 12 (Marks: 5) -- Objective: Use GROUP BY and HAVING to filter on aggregates -- Find customers who have placed orders worth more than $10,000 in total. -- Question Template: Display CustomerName, TotalSpent Columns

SELECT 
    c.CustomerName, SUM((o.Quantityp.Price)) AS TotalSpent
FROM
    northwind.orderdetails o
        JOIN
    northwind.products p ON p.ProductID = o.ProductID
        JOIN
    northwind.orders od ON od.OrderID = o.OrderID
        JOIN
    northwind.customers c ON c.CustomerID = od.CustomerID
GROUP BY c.CustomerName
HAVING SUM((o.Quantityp.Price)) > 10000
ORDER BY TotalSpent DESC;

-- Question 13 (Marks: 5) -- Objective: Aggregate and filter at the order level -- Display order IDs and total order value for orders that exceed $2,000 in value. -- Question Template: Display OrderID, OrderValue Columns

SELECT 
    o.OrderID, SUM((o.Quantityp.Price)) AS OrderValue
FROM
    northwind.orderdetails o
        JOIN
    northwind.products p ON p.ProductID = o.ProductID
GROUP BY o.OrderID
HAVING SUM((o.Quantityp.Price)) > 2000
ORDER BY OrderValue DESC;

-- Question 14 (Marks: 5) -- Objective: Use subqueries in HAVING clause -- Find the name(s) of the customer(s) who placed the largest single order (by value). -- Question Template: Display CustomerName, OrderID, TotalValue Column

SELECT 
    c.CustomerName,
    o.OrderID,
    SUM((o.Quantityp.Price)) AS TotalValue
FROM
    northwind.orderdetails o
        JOIN
    northwind.products p ON p.ProductID = o.ProductID
        JOIN
    northwind.orders od ON od.OrderID = o.OrderID
        JOIN
    northwind.customers c ON c.CustomerID = od.CustomerID
GROUP BY c.CustomerName , o.OrderID
HAVING o.OrderID = (SELECT 
        o.OrderID
    FROM
        northwind.orderdetails o
            JOIN
        northwind.products p ON p.ProductID = o.ProductID
            JOIN
        northwind.orders od ON od.OrderID = o.OrderID
    GROUP BY o.OrderID
    ORDER BY SUM((o.Quantityp.Price)) DESC
    LIMIT 1);

-- Question 15 (Marks: 5) -- Objective: Identify records using NOT IN with subquery -- Get a list of products that have never been ordered. -- Question Template: Display ProductName Columns

SELECT 
    p.ProductName
FROM
    northwind.products p
WHERE
    p.ProductID NOT IN (SELECT DISTINCT
            (ProductID)
        FROM
            northwind.orderdetails);