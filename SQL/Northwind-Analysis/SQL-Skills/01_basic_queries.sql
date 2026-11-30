-- ============================================
-- NORTHWIND BUSINESS ANALYSIS
-- Project: SQL Skills - Basic queries
-- Commands: SELECT, WHERE, ORDER BY
-- Database: Northwind
-- Tool: MySQL
-- ============================================

-- 1. Retrieve all information about all customers.

SELECT * FROM Customers;

-- 2. Retrieve the company name, city and country for all customers.
-- Sort the results alphabetically by company name.

SELECT CompanyName, City, Country
FROM Customers
ORDER BY CompanyName;

-- 3. Retrieve the product name and unit price for all products.
-- Sort the results by unit price in descending order.

SELECT ProductName, UnitPrice
FROM Products
ORDER BY UnitPrice DESC;

-- 4. Retrieve all products with a unit price greater than 50.

SELECT ProductName, UnitPrice
FROM Products
WHERE UnitPrice > 50;

-- 5. Retrieve all customers located in London, Paris or Berlin.
-- Display the company name, city and country.

SELECT CompanyName, City, Country
FROM Customers
WHERE City IN ("London", "Paris", "Berlin");

-- 6. Retrieve all discontinued products.
-- Display the product name and unit price.

SELECT ProductName, UnitPrice
FROM Products
WHERE Discontinued = 1;

-- 7. Retrieve all customers without a specified region.
-- Display the company name, city and country.

SELECT CompanyName, City, Country
FROM Customers
WHERE Region IS NULL;

-- 8. Retrieve all products with "Chef" in their name.
-- Sort the results alphabetically by product name.

SELECT ProductName
FROM Products
WHERE ProductName LIKE "%chef%"
ORDER BY ProductName;

-- 9. Retrieve all orders placed during 1997.
-- Display the order ID, customer ID and order date.

SELECT OrderID, CustomerID, OrderDate
FROM Orders
WHERE OrderDate >= "1997-01-01"
AND OrderDate <= "1997-12-31";

-- 10. Retrieve the five most expensive products.
-- Display the product name and unit price.

SELECT ProductName, UnitPrice
FROM Products
ORDER BY UnitPrice DESC
LIMIT 5;




