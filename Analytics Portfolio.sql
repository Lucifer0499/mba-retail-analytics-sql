use retailanalytics;

-- ==============================================================================
-- RETAIL ANALYTICS: 14 STRATEGIC SQL QUERIES
-- Compliant with MBA project requirements (MySQL Dialect)
-- ==============================================================================

-- ==========================================================
-- CATEGORY 1: Filtering / Sorting / CASE
-- ==========================================================

-- Q1: Transaction Size Categorization (Uses CASE)
SELECT
TransactionID,
SUM(SoldPrice * Quantity) AS TransTotal,
CASE
WHEN SUM(SoldPrice * Quantity) < 50 THEN 'Small'
WHEN SUM(SoldPrice * Quantity) BETWEEN 50 AND 150 THEN 'Medium'
ELSE 'Large'
END AS SizeCategory
FROM Transactions
GROUP BY TransactionID
ORDER BY TransTotal DESC;

-- Q2: Organic & Referral VIPs (Filtering & Sorting)
SELECT
Name,
Segment,
AcquisitionChannel
FROM Customers
WHERE Segment = 'VIP'
AND AcquisitionChannel IN ('Organic', 'Referral')
ORDER BY Name;

-- ==========================================================
-- CATEGORY 2: Aggregate + GROUP BY / HAVING
-- ==========================================================

-- Q3: High-Volume Stores (Aggregate + HAVING)
SELECT
StoreID,
COUNT(DISTINCT TransactionID) AS TotalCheckouts
FROM Transactions
GROUP BY StoreID
HAVING TotalCheckouts > 1;

-- Q4: Average Product Pricing per Department (Aggregate + GROUP BY)
SELECT
Department,
ROUND(AVG(RetailPrice), 2) AS AvgPrice,
COUNT(ProductID) AS ProductCount
FROM Products
GROUP BY Department
HAVING COUNT(ProductID) > 5
ORDER BY AvgPrice DESC;

-- ==========================================================
-- CATEGORY 3: Multi-table JOIN
-- ==========================================================

-- Q5: Employee Revenue Contribution (3-Table JOIN)
SELECT
e.Name AS EmployeeName,
s.Region,
SUM(t.SoldPrice * t.Quantity) AS Revenue
FROM Employees e
JOIN Stores s ON e.StoreID = s.StoreID
JOIN Transactions t ON e.EmployeeID = t.EmployeeID
GROUP BY e.Name, s.Region
ORDER BY Revenue DESC;

-- Q6: Student Segment Purchasing Preferences (3-Table JOIN)
SELECT DISTINCT
p.Department
FROM Customers c
JOIN Transactions t ON c.CustomerID = t.CustomerID
JOIN Products p ON t.ProductID = p.ProductID
WHERE c.Segment = 'Student';

-- Q7: Regional Inventory Valuation (3-Table JOIN)
SELECT
s.StoreName,
SUM(i.StockQty * p.RetailPrice) AS InventoryRetailValue
FROM Inventory i
JOIN Products p ON i.ProductID = p.ProductID
JOIN Stores s ON i.StoreID = s.StoreID
WHERE s.Region = 'West'
GROUP BY s.StoreName;

-- ==========================================================
-- CATEGORY 4: Subquery
-- ==========================================================

-- Q8: Above-Average Spenders (Subquery in HAVING clause)
SELECT
c.Name,
SUM(t.SoldPrice * t.Quantity) AS TotalSpend
FROM Customers c
JOIN Transactions t ON c.CustomerID = t.CustomerID
GROUP BY c.Name
HAVING TotalSpend > (
SELECT AVG(Spend) FROM (
SELECT SUM(SoldPrice * Quantity) AS Spend
FROM Transactions
GROUP BY CustomerID
) AS AvgCLV
)
ORDER BY TotalSpend DESC;

-- ==========================================================
-- CATEGORY 5: Common Table Expressions (CTE)
-- ==========================================================

-- Q9: Profit Margin per Store (Uses CTE)
WITH StoreFinancials AS (
SELECT
t.StoreID,
SUM((t.SoldPrice - p.UnitCost) * t.Quantity) AS TotalProfit,
SUM(t.SoldPrice * t.Quantity) AS TotalRevenue
FROM Transactions t
JOIN Products p ON t.ProductID = p.ProductID
GROUP BY t.StoreID
)
SELECT
s.StoreName,
ROUND((sf.TotalProfit / sf.TotalRevenue) * 100, 2) AS MarginPercent
FROM StoreFinancials sf
JOIN Stores s ON sf.StoreID = s.StoreID
ORDER BY MarginPercent DESC;

-- Q10: Best-Selling Department Identification (CTE + ROW_NUMBER)
WITH CategoryRank AS (
SELECT
p.Department,
SUM(t.Quantity) AS TotalQty,
ROW_NUMBER() OVER(ORDER BY SUM(t.Quantity) DESC) AS rn
FROM Transactions t
JOIN Products p ON t.ProductID = p.ProductID
GROUP BY p.Department
)
SELECT
Department,
TotalQty
FROM CategoryRank
WHERE rn = 1;

-- ==========================================================
-- CATEGORY 6: Window Functions
-- ==========================================================

-- Q11: Store-Level Sales Leaderboard (Uses DENSE_RANK & PARTITION BY)
SELECT
s.StoreName,
e.Name,
SUM(t.SoldPrice * t.Quantity) AS Revenue,
DENSE_RANK() OVER(PARTITION BY s.StoreID ORDER BY SUM(t.SoldPrice * t.Quantity) DESC) AS SalesRank
FROM Employees e
JOIN Stores s ON e.StoreID = s.StoreID
JOIN Transactions t ON e.EmployeeID = t.EmployeeID
GROUP BY s.StoreID, s.StoreName, e.Name;

-- Q12: Cumulative Daily Revenue (Uses OVER for Running Total)
SELECT
TransactionDate,
SUM(SoldPrice * Quantity) AS DailyRevenue,
SUM(SUM(SoldPrice * Quantity)) OVER(ORDER BY TransactionDate) AS RunningTotal
FROM Transactions
GROUP BY TransactionDate;

-- ==========================================================
-- CATEGORY 7: Student-Designed Complex Analytical Queries
-- ==========================================================

-- Q13: Top-Decile Customer Basket Analysis (CTE, Window NTILE, multi-JOIN)
WITH CustomerSpend AS (
SELECT
CustomerID,
NTILE(10) OVER(ORDER BY SUM(SoldPrice * Quantity) DESC) AS Decile
FROM Transactions
GROUP BY CustomerID
),
TopTier AS (
SELECT CustomerID FROM CustomerSpend WHERE Decile = 1
)
SELECT
p.ProductName,
COUNT(t.TransactionID) AS PurchaseFrequency
FROM Transactions t
JOIN TopTier tc ON t.CustomerID = tc.CustomerID
JOIN Products p ON t.ProductID = p.ProductID
GROUP BY p.ProductName
ORDER BY PurchaseFrequency DESC;

-- Q14: Lost Revenue Projection for Stockouts (Math, JOIN, WHERE)
SELECT
s.StoreName,
p.ProductName,
i.StockQty,
(i.ReorderLevel - i.StockQty) * p.RetailPrice AS PotentialLostRevenue
FROM Inventory i
JOIN Products p ON i.ProductID = p.ProductID
JOIN Stores s ON i.StoreID = s.StoreID
WHERE i.StockQty < i.ReorderLevel
ORDER BY PotentialLostRevenue DESC;