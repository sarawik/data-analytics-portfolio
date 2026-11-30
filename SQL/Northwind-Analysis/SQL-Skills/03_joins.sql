-- ============================================
-- NORTHWIND BUSINESS ANALYSIS
-- Project: SQL Skills - Joins
-- Commands: INNER JOIN, LEFT JOIN, joins with multiple tables
-- Database: Northwind
-- Tool: MySQL
-- ============================================

-- 1. Retrieve the product name, unit price and units in stock for all products.
-- Add a calculated column showing the inventory value of each product.

SELECT ProductName, UnitPrice, UnitsInStock, (UnitPrice * UnitsInStock) AS Inventory_Value
FROM Products;

-- 2. Retrieve all products with stock levels below their reorder level.
-- Display the product name, units in stock and reorder level.

SELECT ProductName, UnitsInStock, ReorderLevel
FROM Products
WHERE UnitsInStock < ReorderLevel;

-- 3. Retrieve all orders with a freight cost greater than 100.
-- Sort the results by freight cost in descending order.

SELECT OrderID, Freight
FROM Orders
WHERE Freight > 100
ORDER BY Freight DESC;

-- 4. Count the number of orders placed each year.
-- Display the year and number of orders.

SELECT YEAR(OrderDate), COUNT(OrderDate) AS `Number of Orders`
FROM Orders
GROUP BY YEAR(OrderDate);

-- 5. Calculate the total quantity sold for each product using the order details.
-- Display the product ID and total quantity sold.

SELECT ProductID, SUM(Quantity) AS `Total quantity sold`
FROM `Order Details`
GROUP BY ProductID;

-- 6. Calculate the total sales value for each order.
-- Account for the quantity, unit price and any applicable discount.

SELECT OrderID, ROUND(SUM((UnitPrice * Quantity) * (1 - Discount)), 2) AS "Sales value"
FROM `Order Details`
GROUP BY OrderID;

-- 7. Retrieve all products with a total quantity sold greater than 500.
-- Display the product ID and total quantity sold.

SELECT ProductID, SUM(Quantity) AS "Total quantity sold"
FROM `Order Details`
GROUP BY ProductID
HAVING SUM(Quantity) > 500;

-- 8. Count the number of orders placed by each customer.
-- Display the customer ID and number of orders. Include only customers who have placed more than 10 orders.

SELECT CustomerID, COUNT(OrderID) AS "Number of orders"
FROM Orders
GROUP BY CustomerID
HAVING COUNT(OrderID) > 10;

-- 9. Calculate the average freight cost for each shipping country.
-- Display the shipping country and average freight cost.

SELECT ShipCountry, ROUND(AVG(Freight), 2) AS "Average freight cost"
FROM Orders
GROUP BY ShipCountry;

-- 10. Calculate the total sales value for each year.
-- Use the order date to group sales by year.

SELECT
    YEAR(o.OrderDate) AS `Year`,
    ROUND(SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)), 2) AS Försäljningsvärde
FROM Orders o
INNER JOIN `Order Details` od
    ON o.OrderID = od.OrderID
GROUP BY YEAR(o.OrderDate)
ORDER BY `Year`;

-- 11. Retrieve the company names and order IDs for all customers who have placed orders.

SELECT c.CompanyName, o.OrderID
FROM Customers c
INNER JOIN Orders o
	ON c.CustomerID = o.CustomerID;
    
-- 12. Retrieve the product names and category names for all products.

SELECT p.ProductName, c.CategoryName
FROM Products p
INNER JOIN Categories c
	ON p.CategoryID = c.CategoryID;

-- 13. Retrieve the product names and supplier company names.
-- Sort the results alphabetically by supplier company name.

SELECT p.ProductName, s.CompanyName
FROM Products p
INNER JOIN Suppliers s
	ON p.SupplierID = s.SupplierID
ORDER BY s.CompanyName;

-- 14. Retrieve the order ID, order date and customer company name for all orders.
    
SELECT o.OrderID, o.OrderDate, c.CompanyName
FROM Orders o
INNER JOIN Customers c
	ON o.CustomerID = c.CustomerID;

-- 15. Retrieve the order ID, order date and the first and last name of the employee responsible for each order.

SELECT o.OrderID, o.OrderDate, e.FirstName, e.LastName
FROM Orders o
INNER JOIN Employees e
	ON o.EmployeeID = e.EmployeeID;

-- 16. Retrieve the order ID, product name, quantity and unit price for all order details.

SELECT o.OrderID, od.Quantity, od.UnitPrice, p.ProductName
FROM Orders o
INNER JOIN `Order Details` od
	ON o.OrderID = od.OrderID
INNER JOIN Products p
	ON od.ProductID = p.ProductID;

-- 17. Retrieve the customer company name, order ID and shipper name for all orders.

SELECT o.OrderID, c.CompanyName AS CompanyName, s.CompanyName AS ShipperName
FROM Customers c
INNER JOIN Orders o
	ON c.CustomerID = o.CustomerID
INNER JOIN Shippers s
	ON o.ShipVia = s.ShipperID;

-- 18. Retrieve all products along with their category names and supplier company names.

SELECT p.ProductName, c.CategoryName, s.CompanyName
FROM Products p
INNER JOIN Categories c
	ON p.CategoryID = c.CategoryID
INNER JOIN Suppliers s
	ON p.SupplierID = s.SupplierID;
    
-- 19. Calculate the total sales value for each customer.
-- Display the customer company name and total sales value. Sort the results by sales value in descending order.

SELECT
	c.CompanyName,
	ROUND(SUM((od.UnitPrice * od.Quantity) * (1 - od.Discount)), 2) AS `Total sales value`
FROM Customers c
INNER JOIN Orders o
	ON c.CustomerID = o.CustomerID
INNER JOIN `Order Details` od
	ON o.OrderID = od.OrderID
GROUP BY c.CustomerID
ORDER BY `Total sales value` DESC;

-- 20. Calculate the total sales value for each product category.
-- Display the category name and sales value.

SELECT
	c.CategoryName,
    ROUND(SUM((od.UnitPrice * od.Quantity) * (1 - od.Discount)), 2) AS `Total sales value`
FROM Categories c
INNER JOIN Products p
	ON c.CategoryID = p.CategoryID
LEFT JOIN `Order Details` od
	ON p.ProductID = od.ProductID
GROUP BY c.CategoryID;

