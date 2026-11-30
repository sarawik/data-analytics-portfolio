-- ============================================
-- NORTHWIND BUSINESS ANALYSIS
-- Project: SQL Skills - Advanced analysis
-- Commands: Subqueries, LIMIT, CTEs, window functions
-- Database: Northwind
-- Tool: MySQL
-- ============================================

-- 1. Retrieve the ten customers who have placed the most orders.
-- Display the company name and number of orders.

SELECT c.CompanyName, COUNT(*) AS `Number of Orders`
FROM Customers c
JOIN Orders o
ON c.CustomerID = o.CustomerID
GROUP BY c.CompanyName
ORDER BY `Number of Orders` DESC
LIMIT 10;

-- 2. Retrieve the five best-selling products by quantity sold.
-- Display the product name and total quantity sold.

SELECT p.ProductName, SUM(od.Quantity) AS "Quantity Sold"
FROM Products p
LEFT JOIN `Order Details` od
	ON p.ProductID = od.ProductID
GROUP BY p.ProductName
ORDER BY SUM(od.Quantity) DESC
LIMIT 5;

-- 3. Identify the employees who have handled the most orders.
-- Display the first name, last name and number of orders.

SELECT e.LastName, e.FirstName, COUNT(o.OrderID) AS "Number of Orders"
FROM Employees e
LEFT JOIN Orders o
	ON e.EmployeeID = o.EmployeeID
GROUP BY e.EmployeeID;

-- 4. Retrieve all customers who have not placed any orders.
-- Display the customer ID and company name.

SELECT c.CustomerID, c.CompanyName
FROM Customers c
LEFT JOIN Orders o
	ON c.CustomerID = o.CustomerID
WHERE o.OrderID IS NULL;

-- 5. Retrieve all products that have never been sold. Display the product ID and product name.

SELECT p.ProductID, p.ProductName
FROM Products p
LEFT JOIN `Order Details` od
	ON p.ProductID = od.ProductID
WHERE od.ProductID IS NULL;

-- 6. Retrieve the most recent order date for each customer.
-- Display the company name and latest order date.

SELECT c.CompanyName, MAX(o.OrderDate) AS "Most recent order date"
FROM Customers c
JOIN Orders o
	ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID;
    
-- 7. Identify the product category with the highest total sales value.
-- Display the category name and sales value.

SELECT
	c.CategoryName,
    ROUND(SUM((od.UnitPrice * od.Quantity) * (1 - od.Discount)), 2) AS `Total sales value`
FROM Categories c
LEFT JOIN Products p
	ON c.CategoryID = p.CategoryID
LEFT JOIN `Order Details` od
	ON p.ProductID = od.ProductID
GROUP BY c.CategoryID
ORDER BY `Total sales value` DESC
LIMIT 1;

-- 8. Retrieve all customers whose total purchase value exceeds 10,000.
-- Display the company name and total purchase value.

SELECT
	c.CompanyName,
    ROUND(SUM((od.UnitPrice * od.Quantity) * (1 - od.Discount)), 2) AS `Purchase value`
FROM Customers c
JOIN Orders o
	ON c.CustomerID = o.CustomerID
JOIN `Order Details` od
	ON o.OrderID = od.OrderID
GROUP BY c.CustomerID
HAVING `Purchase value` > 10000;

-- 9. Retrieve all customers and their total purchase value, including customers who have not placed any orders.
-- Assign a purchase value of zero to customers without orders.

SELECT
	c.CompanyName,
	COALESCE(
		ROUND(SUM((od.UnitPrice * od.Quantity) * (1 - od.Discount)), 2),
        0) AS `Purchase value`
FROM Customers c
LEFT JOIN Orders o
	ON c.CustomerID = o.CustomerID
LEFT JOIN `Order Details` od
	ON o.OrderID = od.OrderID
GROUP BY c.CustomerID;

-- 10. Generate a summary by country showing the number of customers, number of orders and total sales value.
-- Sort the results by total sales value in descending order.

SELECT
	c.Country,
	COUNT(DISTINCT c.CustomerID) AS "Number of Customers",
    COUNT(DISTINCT o.OrderID) AS "Number of Orders",
    ROUND(SUM((od.UnitPrice * od.Quantity) * (1 - od.Discount)), 2) AS `Total Sales Value`
FROM Customers c
LEFT JOIN Orders o
	ON c.CustomerID = o.CustomerID
LEFT JOIN `Order Details` od
	ON o.OrderID = od.OrderID
GROUP BY c.Country
ORDER BY `Total Sales Value` DESC;


-- ========================================================================================
-- More advanced
-- ========================================================================================

-- 11. Calculate the total purchase value for each customer
-- and rank customers from highest to lowest using RANK().

WITH `Customer Sales` AS (
	SELECT
		c.CustomerID,
        c.CompanyName,
		COALESCE(
			ROUND(SUM((od.UnitPrice * od.Quantity) * (1 - od.Discount)), 2), 0
		) AS `Total Purchase Value`
	FROM Customers c
	LEFT JOIN Orders o
		ON c.CustomerID = o.CustomerID
	LEFT JOIN `Order Details` od
		ON o.OrderID = od.OrderID
	GROUP BY c.CustomerID
)

SELECT 
	CompanyName,
    `Total Purchase Value`,
    RANK() OVER (ORDER BY `Total Purchase Value` DESC) AS Ranking
FROM `Customer Sales`;

-- 12. Retrieve all products with a unit price above the average unit price of all products.

SELECT ProductName, UnitPrice
FROM Products
WHERE UnitPrice > (
	SELECT AVG(UnitPrice)
    FROM Products
);

-- 13. Retrieve all customers who placed at least one order in both 1996 and 1997.

SELECT
	c.CompanyName,
    COUNT(o.OrderID) AS `Number of Orders`
FROM Customers c
JOIN Orders o
	ON c.CustomerID = o.CustomerID
WHERE YEAR(o.OrderDate) IN (1996, 1997)
GROUP BY c.CustomerID
HAVING COUNT(DISTINCT YEAR(o.OrderDate)) = 2;

-- 14. Calculate each product's percentage share of total sales.

WITH Produktförsäljning AS (
	SELECT
		p.ProductID,
        p.ProductName,
        COALESCE(
			SUM(
				(od.UnitPrice * od.Quantity) * (1 - od.Discount)
			),
		0) AS Försäljning
	FROM Products p
    LEFT JOIN `Order Details` od
		ON p.ProductID = od.ProductID
	GROUP BY p.ProductID
)

SELECT
	ProductName,
    ROUND(
		Försäljning / SUM(Försäljning) OVER () * 100,
        2
	) AS `Försäljning (%)`
FROM Produktförsäljning
ORDER BY `Försäljning (%)` DESC;

-- 15. Identify the year and month with the highest number of orders.

SELECT
	YEAR(OrderDate) AS År,
    MONTH(OrderDate) AS Månad,
    COUNT(*) AS AntalBeställningar
FROM Orders
GROUP BY YEAR(OrderDate), MONTH(OrderDate)
ORDER BY AntalBeställningar DESC
LIMIT 1;


