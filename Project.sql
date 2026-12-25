-- ==============================================================================
-- RETAIL ANALYTICS DATABASE: DATA POPULATION SCRIPT
-- Contains 50 records per table, compliant with all CHECK constraints.
-- Designed to support MBA-level strategic queries.
-- ==============================================================================

-- 0. CREATE AND SELECT THE DATABASE
CREATE DATABASE IF NOT EXISTS RetailAnalytics;
USE RetailAnalytics;

-- DROP EXISTING TABLES (Must be in reverse order of creation)
DROP TABLE IF EXISTS Transactions;
DROP TABLE IF EXISTS Inventory;
DROP TABLE IF EXISTS Employees;
DROP TABLE IF EXISTS Products;
DROP TABLE IF EXISTS Stores;
DROP TABLE IF EXISTS Customers;

-- 1. CREATE TABLES FRESH

-- Create Customers Table
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100) NOT NULL,
    Segment VARCHAR(50),
    AcquisitionChannel VARCHAR(50),
    JoinDate DATE
);

-- Create Stores Table
CREATE TABLE Stores (
    StoreID INT PRIMARY KEY AUTO_INCREMENT,
    StoreName VARCHAR(100) NOT NULL,
    Location VARCHAR(150),
    Region VARCHAR(50)
);

-- Create Products Table
CREATE TABLE Products (
    ProductID INT PRIMARY KEY AUTO_INCREMENT,
    SKU VARCHAR(20) UNIQUE NOT NULL,
    ProductName VARCHAR(100) NOT NULL,
    Department VARCHAR(50),
    UnitCost DECIMAL(10,2),
    RetailPrice DECIMAL(10,2)
);

-- Create Employees Table
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY AUTO_INCREMENT,
    StoreID INT,
    Name VARCHAR(100) NOT NULL,
    Role VARCHAR(50),
    FOREIGN KEY (StoreID) REFERENCES Stores(StoreID)
);

-- Create Inventory Table
CREATE TABLE Inventory (
    InventoryID INT PRIMARY KEY AUTO_INCREMENT,
    StoreID INT,
    ProductID INT,
    StockQty INT DEFAULT 0,
    ReorderLevel INT DEFAULT 10,
    FOREIGN KEY (StoreID) REFERENCES Stores(StoreID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

-- Create Unified Transactions Table
CREATE TABLE Transactions (
    TransactionLineID INT PRIMARY KEY AUTO_INCREMENT,
    TransactionID INT NOT NULL, 
    CustomerID INT,
    StoreID INT,
    EmployeeID INT,
    ProductID INT,
    Quantity INT NOT NULL,
    SoldPrice DECIMAL(10,2) NOT NULL,
    TransactionDate DATE NOT NULL,
    TransactionTime TIME NOT NULL,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (StoreID) REFERENCES Stores(StoreID),
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

-- --------------------------------------------------------
-- 2. INSERT 50 CUSTOMERS
-- Constraints: Segment IN ('VIP', 'Regular', 'Student', NULL)
-- --------------------------------------------------------
INSERT INTO Customers (CustomerID, Name, Segment, AcquisitionChannel, JoinDate) VALUES
(1, 'Aarav Sharma', 'VIP', 'Organic', '2025-01-10'),
(2, 'Priya Patel', 'Regular', 'Paid Ads', '2025-01-12'),
(3, 'Rohan Verma', 'Student', 'Referral', '2025-01-15'),
(4, 'Ananya Singh', NULL, 'Walk-in', '2025-01-18'), -- NULL segment allowed for walk-ins
(5, 'Vihaan Gupta', 'Regular', 'Organic', '2025-01-20'),
(6, 'Diya Reddy', 'Student', 'Paid Ads', '2025-02-01'),
(7, 'Aditya Kumar', 'VIP', 'Organic', '2025-02-05'),
(8, 'Avni Desai', 'Regular', 'Referral', '2025-02-10'),
(9, 'Sai Krishna', 'Student', 'Email', '2025-02-14'),
(10, 'Isha Joshi', 'VIP', 'Paid Ads', '2025-02-20'),
(11, 'Kabir Mehta', 'Regular', 'Organic', '2025-03-01'),
(12, 'Kavya Nair', 'Student', 'Referral', '2025-03-05'),
(13, 'Arjun Rao', 'VIP', 'Email', '2025-03-10'),
(14, 'Meera Iyer', 'Regular', 'Organic', '2025-03-12'),
(15, 'Reyansh Das', 'Student', 'Paid Ads', '2025-03-15'),
(16, 'Sana Khan', 'VIP', 'Referral', '2025-03-20'),
(17, 'Krishna Yadav', 'Regular', 'Email', '2025-04-01'),
(18, 'Riya Chatterjee', 'Student', 'Organic', '2025-04-05'),
(19, 'Ishaan Bose', 'VIP', 'Paid Ads', '2025-04-10'),
(20, 'Nisha Pillai', 'Regular', 'Referral', '2025-04-15'),
(21, 'Shaurya Menon', 'Student', 'Organic', '2025-04-20'),
(22, 'Zara Ali', 'VIP', 'Email', '2025-05-01'),
(23, 'Atharv Kadam', 'Regular', 'Paid Ads', '2025-05-05'),
(24, 'Sneha Patil', 'Student', 'Referral', '2025-05-10'),
(25, 'Darsh Jain', 'VIP', 'Organic', '2025-05-15'),
(26, 'Pooja Agarwal', 'Regular', 'Email', '2025-05-20'),
(27, 'Vivaan Shah', 'Student', 'Paid Ads', '2025-06-01'),
(28, 'Shruti Tiwari', 'VIP', 'Referral', '2025-06-05'),
(29, 'Ayaan Mishra', 'Regular', 'Organic', '2025-06-10'),
(30, 'Aditi Pandey', 'Student', 'Email', '2025-06-15'),
(31, 'Pranav Shukla', 'VIP', 'Paid Ads', '2025-06-20'),
(32, 'Kriti Bhatia', 'Regular', 'Referral', '2025-07-01'),
(33, 'Rudra Kapoor', 'Student', 'Organic', '2025-07-05'),
(34, 'Tanvi Arora', 'VIP', 'Email', '2025-07-10'),
(35, 'Dev Malhotra', 'Regular', 'Paid Ads', '2025-07-15'),
(36, 'Neha Chopra', 'Student', 'Referral', '2025-07-20'),
(37, 'Shivansh Ahuja', 'VIP', 'Organic', '2025-08-01'),
(38, 'Mahi Sethi', 'Regular', 'Email', '2025-08-05'),
(39, 'Lakshya Mehra', 'Student', 'Paid Ads', '2025-08-10'),
(40, 'Tanya Kaur', 'VIP', 'Referral', '2025-08-15'),
(41, 'Aarush Gill', 'Regular', 'Organic', '2025-08-20'),
(42, 'Simran Brar', 'Student', 'Email', '2025-09-01'),
(43, 'Kabir Sandhu', 'VIP', 'Paid Ads', '2025-09-05'),
(44, 'Jasmeet Dhillon', 'Regular', 'Referral', '2025-09-10'),
(45, 'Aryan Cheema', 'Student', 'Organic', '2025-09-15'),
(46, 'Amrita Virk', 'VIP', 'Email', '2025-09-20'),
(47, 'Yash Rathi', 'Regular', 'Paid Ads', '2025-10-01'),
(48, 'Suhani Malik', 'Student', 'Referral', '2025-10-05'),
(49, 'Kunal Khatri', 'VIP', 'Organic', '2025-10-10'),
(50, 'Anushka Goyal', NULL, 'Walk-in', '2025-10-15');

-- --------------------------------------------------------
-- 3. INSERT 50 STORES
-- Constraints: Region IN ('North', 'South', 'East', 'West')
-- --------------------------------------------------------
INSERT INTO Stores (StoreID, StoreName, Location, Region) VALUES
(1, 'Sharda Campus Hub', 'Knowledge Park III, Greater Noida', 'North'),
(2, 'Omaxe Connaught Place', 'Beta II, Greater Noida', 'North'),
(3, 'Venice Mall Outlet', 'Site IV, Greater Noida', 'North'),
(4, 'DLF Mall of India', 'Sector 18, Noida', 'North'),
(5, 'GIP Flagship', 'Sector 38A, Noida', 'North'),
(6, 'Logix City Center', 'Sector 32, Noida', 'North'),
(7, 'Connaught Place Main', 'CP, New Delhi', 'North'),
(8, 'Select Citywalk', 'Saket, New Delhi', 'North'),
(9, 'Vasant Kunj Plaza', 'Vasant Kunj, New Delhi', 'North'),
(10, 'Cyber Hub Express', 'DLF Cyber City, Gurugram', 'North'),
(11, 'Ambience Mall South', 'NH-8, Gurugram', 'North'),
(12, 'MG Road Station', 'MG Road, Gurugram', 'North'),
(13, 'Elante Central', 'Industrial Area, Chandigarh', 'North'),
(14, 'Phoenix Palladium', 'Lower Parel, Mumbai', 'West'),
(15, 'Bandra Kurla Complex', 'BKC, Mumbai', 'West'),
(16, 'Andheri West Hub', 'Lokhandwala, Mumbai', 'West'),
(17, 'Inorbit Malad', 'Malad West, Mumbai', 'West'),
(18, 'Colaba Causeway', 'Colaba, Mumbai', 'West'),
(19, 'Koregaon Park', 'Koregaon Park, Pune', 'West'),
(20, 'FC Road Express', 'Deccan, Pune', 'West'),
(21, 'Viman Nagar Plaza', 'Viman Nagar, Pune', 'West'),
(22, 'Alpha One Ahmedabad', 'Vastrapur, Ahmedabad', 'West'),
(23, 'CG Road Flagship', 'CG Road, Ahmedabad', 'West'),
(24, 'SG Highway Hub', 'SG Highway, Ahmedabad', 'West'),
(25, 'UB City Luxury', 'Vittal Mallya Rd, Bangalore', 'South'),
(26, 'Indiranagar High Street', '100 Feet Rd, Bangalore', 'South'),
(27, 'Koramangala Block 5', 'Koramangala, Bangalore', 'South'),
(28, 'Whitefield Forum', 'Whitefield, Bangalore', 'South'),
(29, 'Brigade Road Express', 'Brigade Road, Bangalore', 'South'),
(30, 'Express Avenue', 'Royapettah, Chennai', 'South'),
(31, 'Phoenix Marketcity Chennai', 'Velachery, Chennai', 'South'),
(32, 'T Nagar Hub', 'T Nagar, Chennai', 'South'),
(33, 'Besant Nagar Outlet', 'Elliot Beach, Chennai', 'South'),
(34, 'Inorbit Cyberabad', 'Hitech City, Hyderabad', 'South'),
(35, 'Jubilee Hills Flagship', 'Road No. 36, Hyderabad', 'South'),
(36, 'Banjara Hills Express', 'Road No. 1, Hyderabad', 'South'),
(37, 'Forum Sujana', 'Kukatpally, Hyderabad', 'South'),
(38, 'South City Mall', 'Prince Anwar Shah Rd, Kolkata', 'East'),
(39, 'Quest Mall Luxury', 'Ballygunge, Kolkata', 'East'),
(40, 'Salt Lake Hub', 'Sector V, Kolkata', 'East'),
(41, 'Park Street Express', 'Park Street, Kolkata', 'East'),
(42, 'New Town Plaza', 'Rajarhat, Kolkata', 'East'),
(43, 'Esplanade Metro', 'Esplanade, Kolkata', 'East'),
(44, 'City Centre Patna', 'Frazer Road, Patna', 'East'),
(45, 'Kankarbagh Hub', 'Kankarbagh, Patna', 'East'),
(46, 'Boring Road Express', 'Boring Road, Patna', 'East'),
(47, 'Janpath Hub', 'Bhubaneswar, East', 'East'),
(48, 'Patia Square', 'KIIT Road, Bhubaneswar', 'East'),
(49, 'GS Road Flagship', 'GS Road, Guwahati', 'East'),
(50, 'Paltan Bazaar', 'Paltan Bazaar, Guwahati', 'East');

-- --------------------------------------------------------
-- 4. INSERT 50 PRODUCTS
-- Constraints: Department IN ('Electronics', 'Apparel', 'Home Goods', 'Beauty', 'Groceries')
-- --------------------------------------------------------
INSERT INTO Products (ProductID, SKU, ProductName, Department, UnitCost, RetailPrice) VALUES
(1, 'ELC-001', 'Wireless Noise-Canceling Headphones', 'Electronics', 80.00, 150.00),
(2, 'ELC-002', 'Bluetooth Smartwatch Model 5', 'Electronics', 60.00, 120.00),
(3, 'ELC-003', '4K Action Camera', 'Electronics', 100.00, 200.00),
(4, 'ELC-004', 'Portable Power Bank 20000mAh', 'Electronics', 15.00, 35.00),
(5, 'ELC-005', 'USB-C Fast Charger Hub', 'Electronics', 10.00, 25.00),
(6, 'ELC-006', 'Wireless Charging Pad', 'Electronics', 12.00, 30.00),
(7, 'ELC-007', 'Smart Home Security Camera', 'Electronics', 40.00, 80.00),
(8, 'ELC-008', 'Ergonomic Wireless Mouse', 'Electronics', 18.00, 40.00),
(9, 'ELC-009', 'Mechanical Gaming Keyboard', 'Electronics', 50.00, 110.00),
(10, 'ELC-010', '1TB External Hard Drive', 'Electronics', 45.00, 85.00),
(11, 'APP-001', 'Men Premium Cotton T-Shirt', 'Apparel', 8.00, 25.00),
(12, 'APP-002', 'Women V-Neck Summer Blouse', 'Apparel', 10.00, 30.00),
(13, 'APP-003', 'Unisex Graphic Hoodie', 'Apparel', 15.00, 45.00),
(14, 'APP-004', 'Slim Fit Denim Jeans', 'Apparel', 20.00, 55.00),
(15, 'APP-005', 'Athletic Running Shorts', 'Apparel', 9.00, 22.00),
(16, 'APP-006', 'Breathable Yoga Pants', 'Apparel', 12.00, 35.00),
(17, 'APP-007', 'Waterproof Winter Jacket', 'Apparel', 35.00, 90.00),
(18, 'APP-008', 'Formal Leather Belt', 'Apparel', 7.00, 20.00),
(19, 'APP-009', 'Running Sneakers Max Comfort', 'Apparel', 25.00, 70.00),
(20, 'APP-010', 'Canvas Casual Shoes', 'Apparel', 18.00, 45.00),
(21, 'HOM-001', 'Ceramic Coffee Mug Set (4)', 'Home Goods', 10.00, 25.00),
(22, 'HOM-002', 'Non-Stick Frying Pan 10-inch', 'Home Goods', 15.00, 35.00),
(23, 'HOM-003', 'Stainless Steel Water Bottle', 'Home Goods', 6.00, 18.00),
(24, 'HOM-004', 'Memory Foam Bath Mat', 'Home Goods', 8.00, 22.00),
(25, 'HOM-005', 'Aromatherapy Oil Diffuser', 'Home Goods', 12.00, 30.00),
(26, 'HOM-006', 'LED Desk Lamp with USB', 'Home Goods', 14.00, 35.00),
(27, 'HOM-007', 'Orthopedic Bed Pillow', 'Home Goods', 18.00, 45.00),
(28, 'HOM-008', '100% Cotton Bath Towel', 'Home Goods', 9.00, 20.00),
(29, 'HOM-009', 'Bamboo Cutting Board', 'Home Goods', 11.00, 25.00),
(30, 'HOM-010', 'Glass Food Storage Containers', 'Home Goods', 16.00, 35.00),
(31, 'BTY-001', 'Vitamin C Face Serum', 'Beauty', 12.00, 35.00),
(32, 'BTY-002', 'Hydrating Daily Moisturizer', 'Beauty', 9.00, 25.00),
(33, 'BTY-003', 'SPF 50 Sunscreen Lotion', 'Beauty', 7.00, 20.00),
(34, 'BTY-004', 'Charcoal Clay Face Mask', 'Beauty', 8.00, 22.00),
(35, 'BTY-005', 'Organic Lip Balm Set', 'Beauty', 4.00, 12.00),
(36, 'BTY-006', 'Matte Liquid Lipstick', 'Beauty', 6.00, 18.00),
(37, 'BTY-007', 'Waterproof Mascara', 'Beauty', 5.00, 15.00),
(38, 'BTY-008', 'Argan Oil Hair Serum', 'Beauty', 10.00, 28.00),
(39, 'BTY-009', 'Sulfate-Free Shampoo', 'Beauty', 8.00, 22.00),
(40, 'BTY-010', 'Exfoliating Body Scrub', 'Beauty', 7.00, 19.00),
(41, 'GRO-001', 'Organic Green Tea Bags (50)', 'Groceries', 5.00, 12.00),
(42, 'GRO-002', 'Roasted Arabica Coffee Beans', 'Groceries', 9.00, 20.00),
(43, 'GRO-003', 'Raw Organic Honey 500g', 'Groceries', 6.00, 15.00),
(44, 'GRO-004', 'Extra Virgin Olive Oil 1L', 'Groceries', 12.00, 25.00),
(45, 'GRO-005', 'Himalayan Pink Salt 1kg', 'Groceries', 3.00, 8.00),
(46, 'GRO-006', 'Mixed Roasted Nuts 500g', 'Groceries', 10.00, 22.00),
(47, 'GRO-007', 'Gluten-Free Oats 1kg', 'Groceries', 4.00, 10.00),
(48, 'GRO-008', 'Dark Chocolate Bar 85%', 'Groceries', 2.00, 6.00),
(49, 'GRO-009', 'Quinoa Organic 500g', 'Groceries', 5.00, 12.00),
(50, 'GRO-010', 'Almond Milk Unsweetened 1L', 'Groceries', 2.50, 7.00);

-- --------------------------------------------------------
-- 5. INSERT 50 EMPLOYEES 
-- Constraints: Role IN ('Manager', 'Cashier')
-- --------------------------------------------------------
INSERT INTO Employees (EmployeeID, StoreID, Name, Role) VALUES
(1, 1, 'Karan Singh', 'Manager'),
(2, 1, 'Priya Das', 'Cashier'),
(3, 2, 'Ravi Kumar', 'Manager'),
(4, 2, 'Suman Gupta', 'Cashier'),
(5, 3, 'Deepak Verma', 'Manager'),
(6, 3, 'Neha Sharma', 'Cashier'),
(7, 4, 'Alok Nath', 'Manager'),
(8, 4, 'Megha Jain', 'Cashier'),
(9, 5, 'Vikas Patel', 'Manager'),
(10, 5, 'Anjali Tiwari', 'Cashier'),
(11, 6, 'Suraj Reddy', 'Manager'),
(12, 6, 'Kiran Desai', 'Cashier'),
(13, 7, 'Manoj Joshi', 'Manager'),
(14, 7, 'Swati Nair', 'Cashier'),
(15, 8, 'Amitabh Rao', 'Manager'),
(16, 8, 'Rekha Iyer', 'Cashier'),
(17, 9, 'Prakash Khan', 'Manager'),
(18, 9, 'Pooja Yadav', 'Cashier'),
(19, 10, 'Sanjay Bose', 'Manager'),
(20, 10, 'Nita Pillai', 'Cashier'),
(21, 11, 'Rajesh Menon', 'Manager'),
(22, 11, 'Anu Ali', 'Cashier'),
(23, 12, 'Sunil Kadam', 'Manager'),
(24, 12, 'Kavita Patil', 'Cashier'),
(25, 13, 'Rakesh Jain', 'Manager'),
(26, 13, 'Divya Agarwal', 'Cashier'),
(27, 14, 'Dinesh Shah', 'Manager'),
(28, 14, 'Rashmi Tiwari', 'Cashier'),
(29, 15, 'Ashok Mishra', 'Manager'),
(30, 15, 'Nandini Pandey', 'Cashier'),
(31, 16, 'Mahesh Shukla', 'Manager'),
(32, 16, 'Shikha Bhatia', 'Cashier'),
(33, 17, 'Gaurav Kapoor', 'Manager'),
(34, 17, 'Radhika Arora', 'Cashier'),
(35, 18, 'Saurabh Malhotra', 'Manager'),
(36, 18, 'Bhavna Chopra', 'Cashier'),
(37, 19, 'Prashant Ahuja', 'Manager'),
(38, 19, 'Geeta Sethi', 'Cashier'),
(39, 20, 'Naveen Mehra', 'Manager'),
(40, 20, 'Seema Kaur', 'Cashier'),
(41, 21, 'Harish Gill', 'Manager'),
(42, 21, 'Arti Brar', 'Cashier'),
(43, 22, 'Tarun Sandhu', 'Manager'),
(44, 22, 'Monica Dhillon', 'Cashier'),
(45, 23, 'Nitin Cheema', 'Manager'),
(46, 23, 'Kajal Virk', 'Cashier'),
(47, 24, 'Varun Rathi', 'Manager'),
(48, 24, 'Ritu Malik', 'Cashier'),
(49, 25, 'Rohit Khatri', 'Manager'),
(50, 25, 'Sneha Goyal', 'Cashier');

-- --------------------------------------------------------
-- 6. INSERT 50 INVENTORY RECORDS
-- Data Logic: Items 9, 13, 40 intentionally set below ReorderLevel to trigger Alerts.
-- Data Logic: Items 48, 49, 50 have high stock, but will not be in Transactions (Triggers 'Dead Stock' query).
-- --------------------------------------------------------
INSERT INTO Inventory (InventoryID, StoreID, ProductID, StockQty, ReorderLevel) VALUES
(1, 1, 1, 45, 15),
(2, 2, 2, 12, 10), 
(3, 3, 3, 30, 20),
(4, 4, 4, 8, 15),  
(5, 5, 5, 100, 50),
(6, 6, 6, 22, 15),
(7, 7, 7, 15, 10),
(8, 8, 8, 60, 20),
(9, 9, 9, 3, 5),   -- ALERT: Below ReorderLevel
(10, 10, 10, 40, 25),
(11, 11, 11, 120, 50),
(12, 12, 12, 85, 30),
(13, 13, 13, 18, 20), -- ALERT: Below ReorderLevel
(14, 14, 14, 55, 25),
(15, 15, 15, 75, 40),
(16, 16, 16, 90, 45),
(17, 17, 17, 16, 15), 
(18, 18, 18, 150, 60),
(19, 19, 19, 32, 20),
(20, 20, 20, 48, 25),
(21, 21, 21, 65, 30),
(22, 22, 22, 25, 15),
(23, 23, 23, 110, 50),
(24, 24, 24, 42, 20),
(25, 25, 25, 16, 15), 
(26, 26, 26, 80, 40),
(27, 27, 27, 28, 20),
(28, 28, 28, 95, 50),
(29, 29, 29, 16, 15),
(30, 30, 30, 60, 30),
(31, 31, 31, 35, 20),
(32, 32, 32, 12, 10),
(33, 33, 33, 85, 40),
(34, 34, 34, 45, 25),
(35, 35, 35, 19, 15),
(36, 36, 36, 70, 35),
(37, 37, 37, 22, 15),
(38, 38, 38, 105, 50),
(39, 39, 39, 50, 25),
(40, 40, 40, 9, 10),  -- ALERT: Below ReorderLevel
(41, 41, 41, 130, 60),
(42, 42, 42, 65, 30),
(43, 43, 43, 40, 20),
(44, 44, 44, 25, 15),
(45, 45, 45, 150, 75),
(46, 46, 46, 80, 40),
(47, 47, 47, 55, 30),
(48, 1, 48, 100, 15), -- DEAD STOCK: High inventory, NO transactions
(49, 2, 49, 90, 45),  -- DEAD STOCK: High inventory, NO transactions
(50, 3, 50, 85, 20);  -- DEAD STOCK: High inventory, NO transactions

-- --------------------------------------------------------
-- 7. INSERT 50 UNIFIED TRANSACTIONS (Line Items)
-- Data Logic: Dates are set in late September/October 2026 to fit the 30-day window.
-- Data Logic: Products 48, 49, 50 intentionally omitted. 
-- --------------------------------------------------------
DELETE FROM Transactions;

INSERT INTO Transactions (TransactionLineID, TransactionID, CustomerID, StoreID, EmployeeID, ProductID, Quantity, SoldPrice, TransactionDate, TransactionTime) VALUES
(1, 1001, 1, 1, 1, 1, 1, 150.00, '2026-10-15', '10:00:00'),
(2, 1002, 2, 2, 3, 2, 1, 120.00, '2026-10-15', '11:15:00'),
(3, 1003, 3, 3, 5, 3, 2, 200.00, '2026-10-15', '12:30:00'),
(4, 1004, 4, 4, 7, 4, 1, 35.00, '2026-10-16', '14:45:00'),
(5, 1005, 5, 5, 9, 5, 1, 25.00, '2026-10-16', '16:20:00'),
(6, 1006, 6, 6, 11, 6, 1, 30.00, '2026-10-16', '18:10:00'),
(7, 1007, 7, 7, 13, 7, 1, 80.00, '2026-10-17', '09:05:00'),
(8, 1008, 8, 8, 15, 8, 2, 40.00, '2026-10-17', '10:50:00'),
(9, 1009, 9, 9, 17, 9, 1, 110.00, '2026-10-17', '13:15:00'),
(10, 1010, 10, 10, 19, 10, 3, 85.00, '2026-10-18', '15:40:00'),
(11, 1011, 11, 11, 21, 11, 1, 25.00, '2026-10-18', '17:25:00'),
(12, 1012, 12, 12, 23, 12, 5, 30.00, '2026-10-19', '11:00:00'),
(13, 1013, 13, 13, 25, 13, 1, 45.00, '2026-10-19', '12:45:00'),
(14, 1014, 14, 14, 27, 14, 2, 55.00, '2026-10-19', '14:30:00'),
(15, 1015, 15, 15, 29, 15, 1, 22.00, '2026-10-20', '09:15:00'),
(16, 1016, 16, 16, 31, 16, 3, 35.00, '2026-10-20', '10:40:00'),
(17, 1017, 17, 17, 33, 17, 1, 90.00, '2026-10-20', '13:20:00'),
(18, 1018, 18, 18, 35, 18, 1, 20.00, '2026-10-21', '15:55:00'),
(19, 1019, 19, 19, 37, 19, 2, 70.00, '2026-10-21', '17:10:00'),
(20, 1020, 20, 20, 39, 20, 4, 45.00, '2026-10-22', '09:35:00'),
(21, 1021, 21, 21, 41, 21, 1, 25.00, '2026-10-22', '11:50:00'),
(22, 1022, 22, 22, 43, 22, 2, 35.00, '2026-10-22', '14:05:00'),
(23, 1023, 23, 23, 45, 23, 3, 18.00, '2026-10-23', '16:30:00'),
(24, 1024, 24, 24, 47, 24, 5, 22.00, '2026-10-23', '18:45:00'),
(25, 1025, 25, 25, 49, 25, 1, 30.00, '2026-10-24', '10:10:00'),
(26, 1026, 26, 26, 1, 26, 1, 35.00, '2026-10-24', '12:25:00'),
(27, 1027, 27, 27, 3, 27, 2, 45.00, '2026-10-24', '15:40:00'),
(28, 1028, 28, 28, 5, 28, 3, 20.00, '2026-10-25', '09:55:00'),
(29, 1029, 29, 29, 7, 29, 1, 25.00, '2026-10-25', '11:30:00'),
(30, 1030, 30, 30, 9, 30, 2, 35.00, '2026-10-25', '13:45:00'),
(31, 1031, 31, 31, 11, 31, 1, 35.00, '2026-10-26', '16:00:00'),
(32, 1032, 32, 32, 13, 32, 4, 25.00, '2026-10-26', '10:15:00'),
(33, 1033, 33, 33, 15, 33, 1, 20.00, '2026-10-26', '12:50:00'),
(34, 1034, 34, 34, 17, 34, 2, 22.00, '2026-10-26', '15:05:00'),
(35, 1035, 35, 35, 19, 35, 1, 12.00, '2026-10-26', '17:20:00'),
(36, 1036, 36, 36, 21, 36, 3, 18.00, '2026-10-26', '09:30:00'),
(37, 1037, 37, 37, 23, 37, 1, 15.00, '2026-10-26', '11:45:00'),
(38, 1038, 38, 38, 25, 38, 2, 28.00, '2026-10-26', '14:00:00'),
(39, 1039, 39, 39, 27, 39, 4, 22.00, '2026-10-26', '16:15:00'),
(40, 1040, 40, 40, 29, 40, 1, 19.00, '2026-10-26', '16:15:00'),
(41, 1041, 41, 41, 31, 41, 1, 12.00, '2026-10-26', '16:30:00'),
(42, 1042, 42, 42, 33, 42, 2, 20.00, '2026-10-26', '16:45:00'),
(43, 1043, 43, 43, 35, 43, 1, 15.00, '2026-10-26', '17:00:00'),
(44, 1044, 44, 44, 37, 44, 3, 25.00, '2026-10-26', '17:15:00'),
(45, 1045, 45, 45, 39, 45, 1, 8.00, '2026-10-26', '17:30:00'),
(46, 1046, 46, 46, 41, 46, 2, 22.00, '2026-10-26', '17:45:00'),
(47, 1047, 47, 47, 43, 47, 1, 10.00, '2026-10-26', '18:00:00'),
(48, 1048, 48, 1, 1, 1, 1, 150.00, '2026-10-26', '18:15:00'), 
(49, 1049, 49, 2, 3, 2, 2, 120.00, '2026-10-26', '18:30:00'),
(50, 1050, 50, 3, 5, 3, 1, 200.00, '2026-10-26', '18:45:00');


-- Showing the created tables

select * from Customers;

select * from Stores;

select * from Products;

select * from Employees;

select * from Inventory;

select * from Transactions;


-- ==============================================================================
-- MBA ANALYTICAL SQL QUERIES
-- Designed to analyze the populated dataset above.
-- ==============================================================================

-- 1. Financial Performance: Gross Profit & Margin by Department
SELECT 
    p.Department,
    SUM(t.Quantity) AS TotalUnitsSold,
    SUM(t.SoldPrice * t.Quantity) AS TotalRevenue,
    SUM(p.UnitCost * t.Quantity) AS TotalCOGS, 
    SUM((t.SoldPrice - p.UnitCost) * t.Quantity) AS GrossProfit,
    ROUND((SUM((t.SoldPrice - p.UnitCost) * t.Quantity) / NULLIF(SUM(t.SoldPrice * t.Quantity), 0)) * 100, 2) AS GrossMarginPercent
FROM Transactions t
JOIN Products p ON t.ProductID = p.ProductID
GROUP BY p.Department
ORDER BY GrossMarginPercent DESC;

-- 2. Marketing Strategy: Customer Value by Segment
SELECT 
    c.Segment,
    COUNT(DISTINCT c.CustomerID) AS TotalCustomersInSegment,
    COUNT(DISTINCT t.TransactionID) AS TotalStoreVisits,
    SUM(t.SoldPrice * t.Quantity) AS TotalRevenue,
    ROUND(SUM(t.SoldPrice * t.Quantity) / NULLIF(COUNT(DISTINCT c.CustomerID), 0), 2) AS AvgSpendPerCustomer
FROM Customers c
LEFT JOIN Transactions t ON c.CustomerID = t.CustomerID
GROUP BY c.Segment
ORDER BY TotalRevenue DESC;

-- 3. Operations Management: Peak Store Hours for Staffing
SELECT 
    s.StoreName,
    EXTRACT(HOUR FROM t.TransactionTime) AS HourOfDay,
    COUNT(DISTINCT t.TransactionID) AS CustomerTraffic,
    SUM(t.Quantity) AS ItemsProcessed,
    SUM(t.SoldPrice * t.Quantity) AS HourlyRevenue
FROM Transactions t
JOIN Stores s ON t.StoreID = s.StoreID
GROUP BY s.StoreName, EXTRACT(HOUR FROM t.TransactionTime)
ORDER BY s.StoreName, CustomerTraffic DESC;

-- 4. Supply Chain: Identifying Dead Stock
-- Uses the dataset (Products 48, 49, 50) which were added to inventory but excluded from Transactions
SELECT 
    s.StoreName,
    p.ProductName,
    p.Department,
    i.StockQty AS CurrentShelfStock,
    COALESCE(SUM(t.Quantity), 0) AS UnitsSoldLast30Days
FROM Inventory i
JOIN Products p ON i.ProductID = p.ProductID
JOIN Stores s ON i.StoreID = s.StoreID
LEFT JOIN Transactions t ON i.ProductID = t.ProductID 
    AND i.StoreID = t.StoreID 
    AND t.TransactionDate >= CURRENT_DATE - INTERVAL 30 day
WHERE i.StockQty > 0
GROUP BY s.StoreName, p.ProductName, p.Department, i.StockQty
HAVING COALESCE(SUM(t.Quantity), 0) = 0
ORDER BY CurrentShelfStock DESC;

-- 5. Supply Chain: Low Stock Reorder Alerts
-- Specifically identifies the items set with StockQty < ReorderLevel in the INSERT block
SELECT 
    s.StoreName,
    p.ProductName,
    i.StockQty,
    i.ReorderLevel,
    CASE 
        WHEN i.StockQty <= i.ReorderLevel THEN 'Reorder Immediately'
        WHEN i.StockQty <= i.ReorderLevel * 1.5 THEN 'Watchlist'
        ELSE 'Fully Stocked'
    END AS InventoryStatus
FROM Inventory i
JOIN Stores s ON i.StoreID = s.StoreID
JOIN Products p ON i.ProductID = p.ProductID
WHERE i.StockQty <= i.ReorderLevel * 1.5
ORDER BY i.StockQty ASC;

