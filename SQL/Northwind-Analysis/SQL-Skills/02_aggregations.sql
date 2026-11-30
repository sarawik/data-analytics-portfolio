-- ============================================
-- NORTHWIND BUSINESS ANALYSIS
-- Project: SQL Skills - Aggregations
-- Commands: DISTINCT, COUNT, SUM, AVG, GROUP BY, HAVING
-- Database: Northwind
-- Tool: MySQL
-- ============================================

-- 1. Retrieve all unique countries represented in the Customers table.
-- Exclude duplicate values.

SELECT DISTINCT Country
FROM Customers;

-- 2. Count the total number of customers in the Customers table.

SELECT COUNT(CompanyName)
FROM Customers;

-- 3. Count the total number of products in the Products table.

SELECT COUNT(ProductID)
FROM Products;

-- 4. Calculate the average unit price of all products.

SELECT AVG(UnitPrice)
FROM Products;

-- 5. Retrieve the highest and lowest unit prices among all products.

SELECT MAX(UnitPrice), MIN(UnitPrice)
FROM Products;

-- Retrieve the product name and unit price for the products with the highest or lowest unit price.

SELECT ProductName, UnitPrice
FROM Products
WHERE UnitPrice = (SELECT MAX(UnitPrice) FROM Products)
OR UnitPrice = (SELECT MIN(UnitPrice) FROM Products)
;

-- 6. Count the number of customers in each country.
-- Display the country and customer count. Sort the results by customer count in descending order.

SELECT Country, COUNT(*)
FROM Customers
GROUP BY Country
ORDER BY COUNT(*) DESC;

-- 7. Calculate the average unit price for each product category.
-- Display the category ID and average unit price.

SELECT CategoryID, AVG(UnitPrice)
FROM Products
GROUP BY CategoryID;

-- 8. Calculate the total number of units in stock for each product category.
-- Display the category ID and total units in stock.

SELECT CategoryID, SUM(UnitsInStock)
FROM Products
GROUP BY CategoryID;

-- 9. Retrieve all countries with more than five customers.
-- Display the country and customer count.

SELECT Country, COUNT(CompanyName) AS CustomerCount
FROM Customers
GROUP BY Country
HAVING COUNT(CompanyName) > 5
;

-- Alternative solution with an additional filter for NULL values:

SELECT Country, COUNT(CompanyName) AS CustomerCount
FROM Customers
WHERE Country IS NOT NULL
GROUP BY Country
HAVING COUNT(CompanyName) > 5
;

-- 10. Calculate the total inventory value of all products.
-- Inventory value is calculated by multiplying each product's unit price by the number of units in stock.

SELECT SUM(UnitPrice * UnitsInStock) AS Total_Inventory_Value
FROM Products;

-- 11. Calculate the inventory value for each individual product.
-- Display the product ID, product name and inventory value.

SELECT ProductID, ProductName, (UnitPrice * UnitsInStock) AS Inventory_Value
FROM Products;
