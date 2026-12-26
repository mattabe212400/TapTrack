/*
Team Gold 1 - TapTrack
MIS 3200 - Database Management
Client: Stan Tap, Ames, Iowa

This script creates our tables, adds sample data, and answers
10 business questions. All sample data is fictional.
*/

-- Part 1: Select our database
USE gold1_database;

-- Part 2: Drop existing tables
-- This deletes the existing project data.
-- Drop the tables with foreign keys first.
DROP TABLE IF EXISTS Event_Promotion;

DROP TABLE IF EXISTS Details;

DROP TABLE IF EXISTS Orders;

DROP TABLE IF EXISTS Customer;

DROP TABLE IF EXISTS Menu;

DROP TABLE IF EXISTS Promotion;

DROP TABLE IF EXISTS Event;

-- Part 3: Create tables

-- Customer
CREATE TABLE Customer (
    Customer_ID INT NOT NULL,
    First_Name VARCHAR(50) NOT NULL,
    Last_Name VARCHAR(50) NOT NULL,
    Email VARCHAR(100),
    Phone_Number VARCHAR(20),
    PRIMARY KEY (Customer_ID)
);


-- Menu
CREATE TABLE Menu (
    Menu_Item_ID INT NOT NULL,
    Item_Name VARCHAR(100) NOT NULL,
    Category VARCHAR(50) NOT NULL,
    Current_Price DECIMAL(8,2) NOT NULL,
    Availability_Status VARCHAR(20) NOT NULL,
    PRIMARY KEY (Menu_Item_ID),
    CHECK (Current_Price >= 0)
);


-- Promotion
CREATE TABLE Promotion (
    Promotion_ID INT NOT NULL,
    Promotion_Name VARCHAR(100) NOT NULL,
    Description VARCHAR(255),
    Discount_Type VARCHAR(20) NOT NULL,
    Discount_Value DECIMAL(8,2) NOT NULL,
    Start_Date DATE NOT NULL,
    End_Date DATE NOT NULL,
    PRIMARY KEY (Promotion_ID),
    CHECK (Discount_Type IN ('Percentage', 'Fixed')),
    CHECK (Discount_Value >= 0),
    CHECK (Discount_Type <> 'Percentage' OR Discount_Value <= 100),
    CHECK (End_Date >= Start_Date)
);


-- Event
CREATE TABLE Event (
    Event_ID INT NOT NULL,
    Event_Name VARCHAR(100) NOT NULL,
    Event_Type VARCHAR(50) NOT NULL,
    Start_Date_Time DATETIME NOT NULL,
    End_Date_Time DATETIME NOT NULL,
    PRIMARY KEY (Event_ID),
    CHECK (End_Date_Time > Start_Date_Time)
);


-- Orders
CREATE TABLE Orders (
    Order_ID INT NOT NULL,
    Order_Date_Time DATETIME NOT NULL,
    Order_Status VARCHAR(20) NOT NULL,
    Payment_Type VARCHAR(20),
    Customer_ID INT,
    Event_ID INT,
    PRIMARY KEY (Order_ID),
    CONSTRAINT fk_orders_customer
        FOREIGN KEY (Customer_ID)
        REFERENCES Customer(Customer_ID),
    CONSTRAINT fk_orders_event
        FOREIGN KEY (Event_ID)
        REFERENCES Event(Event_ID)
);


-- Details
-- Discount_Amount is the discount per item, not for the whole line.
CREATE TABLE Details (
    Order_Item_ID INT NOT NULL,
    Order_ID INT NOT NULL,
    Menu_Item_ID INT NOT NULL,
    Promotion_ID INT,
    Quantity INT NOT NULL,
    Unit_Price DECIMAL(8,2) NOT NULL,
    Discount_Amount DECIMAL(8,2) NOT NULL DEFAULT 0,
    PRIMARY KEY (Order_Item_ID),
    CONSTRAINT fk_details_order
        FOREIGN KEY (Order_ID)
        REFERENCES Orders(Order_ID),
    CONSTRAINT fk_details_menu
        FOREIGN KEY (Menu_Item_ID)
        REFERENCES Menu(Menu_Item_ID),
    CONSTRAINT fk_details_promotion
        FOREIGN KEY (Promotion_ID)
        REFERENCES Promotion(Promotion_ID),
    CHECK (Quantity > 0),
    CHECK (Unit_Price >= 0),
    CHECK (Discount_Amount >= 0 AND Discount_Amount <= Unit_Price),
    CHECK (Promotion_ID IS NOT NULL OR Discount_Amount = 0)
);


-- Event_Promotion
CREATE TABLE Event_Promotion (
    Event_ID INT NOT NULL,
    Promotion_ID INT NOT NULL,
    PRIMARY KEY (Event_ID, Promotion_ID),
    CONSTRAINT fk_ep_event
        FOREIGN KEY (Event_ID)
        REFERENCES Event(Event_ID),
    CONSTRAINT fk_ep_promotion
        FOREIGN KEY (Promotion_ID)
        REFERENCES Promotion(Promotion_ID)
);

-- Part 4: Insert sample data

-- Customer
INSERT INTO Customer
    (Customer_ID, First_Name, Last_Name, Email, Phone_Number)
VALUES
    (1, 'Alex', 'Johnson', 'alex.johnson@example.com', '515-555-0101'),
    (2, 'Taylor', 'Smith', 'taylor.smith@example.com', '515-555-0102'),
    (3, 'Jordan', 'Davis', 'jordan.davis@example.com', '515-555-0103'),
    (4, 'Morgan', 'Brown', 'morgan.brown@example.com', NULL),
    (5, 'Casey', 'Wilson', NULL, '515-555-0105'),
    (6, 'Jamie', 'Miller', 'jamie.miller@example.com', '515-555-0106'),
    (7, 'Riley', 'Anderson', 'riley.anderson@example.com', NULL),
    (8, 'Cameron', 'Thomas', NULL, '515-555-0108'),
    (9, 'Avery', 'Moore', 'avery.moore@example.com', '515-555-0109'),
    (10, 'Sam', 'Martin', NULL, NULL);


-- Menu
INSERT INTO Menu
    (Menu_Item_ID, Item_Name, Category,
     Current_Price, Availability_Status)
VALUES
    (1, 'Cheeseburger', 'Entree', 12.00, 'Available'),
    (2, 'Chicken Sandwich', 'Entree', 11.00, 'Available'),
    (3, 'Chicken Wings', 'Appetizer', 10.00, 'Available'),
    (4, 'Nachos', 'Appetizer', 9.00, 'Available'),
    (5, 'Mozzarella Sticks', 'Appetizer', 8.00, 'Available'),
    (6, 'French Fries', 'Side', 4.00, 'Available'),
    (7, 'Onion Rings', 'Side', 5.00, 'Available'),
    (8, 'Soda', 'Nonalcoholic Beverage', 3.00, 'Available'),
    (9, 'Iced Tea', 'Nonalcoholic Beverage', 3.00, 'Available'),
    (10, 'Domestic Draft Beer', 'Alcoholic Beverage', 5.00, 'Available'),
    (11, 'Craft Draft Beer', 'Alcoholic Beverage', 7.00, 'Available'),
    (12, 'Seasonal Pretzel Bites', 'Appetizer', 7.00, 'Unavailable');


-- Promotion
INSERT INTO Promotion
    (Promotion_ID, Promotion_Name, Description,
     Discount_Type, Discount_Value, Start_Date, End_Date)
VALUES
    (1, 'Wings Special',
     '20 percent off chicken wings.',
     'Percentage', 20.00, '2026-11-01', '2026-11-30'),

    (2, 'Draft Beer Special',
     '2 dollars off domestic draft beer.',
     'Fixed', 2.00, '2026-11-01', '2026-11-30'),

    (3, 'Appetizer Special',
     '10 percent off appetizers.',
     'Percentage', 10.00, '2026-11-01', '2026-11-30'),

    (4, 'Burger Special',
     '3 dollars off cheeseburgers.',
     'Fixed', 3.00, '2026-11-01', '2026-11-30'),

    (5, 'December Food Special',
     '15 percent off entrees.',
     'Percentage', 15.00, '2026-12-01', '2026-12-31');


-- Event
INSERT INTO Event
    (Event_ID, Event_Name, Event_Type,
     Start_Date_Time, End_Date_Time)
VALUES
    (1, 'College Football Watch Party', 'Watch Party',
     '2026-11-07 14:00:00', '2026-11-07 18:00:00'),

    (2, 'Sports Trivia Night', 'Trivia',
     '2026-11-10 19:00:00', '2026-11-10 21:00:00'),

    (3, 'Pool Tournament', 'Tournament',
     '2026-11-13 18:00:00', '2026-11-13 22:00:00'),

    (4, 'Sunday Football Watch Party', 'Watch Party',
     '2026-11-15 12:00:00', '2026-11-15 19:00:00'),

    (5, 'Community Game Night', 'Game Night',
     '2026-11-19 19:00:00', '2026-11-19 22:00:00');


-- Event_Promotion
INSERT INTO Event_Promotion (Event_ID, Promotion_ID)
VALUES
    (1, 1),
    (1, 2),
    (2, 3),
    (3, 2),
    (3, 4),
    (4, 1),
    (4, 2);


-- Orders
INSERT INTO Orders
    (Order_ID, Order_Date_Time, Order_Status,
     Payment_Type, Customer_ID, Event_ID)
VALUES
    (1, '2026-11-07 14:15:00', 'Completed', 'Card', 1, 1),
    (2, '2026-11-07 14:40:00', 'Completed', 'Cash', 2, 1),
    (3, '2026-11-07 15:10:00', 'Completed', 'Card', NULL, 1),
    (4, '2026-11-07 16:20:00', 'Completed', 'Card', 3, 1),

    (5, '2026-11-09 12:30:00', 'Completed', 'Cash', 4, NULL),
    (6, '2026-11-09 18:45:00', 'Completed', 'Card', 1, NULL),

    (7, '2026-11-10 19:10:00', 'Completed', 'Card', 5, 2),
    (8, '2026-11-10 19:35:00', 'Completed', 'Cash', 6, 2),
    (9, '2026-11-10 20:15:00', 'Completed', 'Card', NULL, 2),

    (10, '2026-11-12 17:30:00', 'Completed', 'Card', 7, NULL),

    (11, '2026-11-13 18:20:00', 'Completed', 'Card', 2, 3),
    (12, '2026-11-13 19:00:00', 'Completed', 'Cash', 8, 3),
    (13, '2026-11-13 20:10:00', 'Completed', 'Card', 3, 3),

    (14, '2026-11-15 12:20:00', 'Completed', 'Card', 1, 4),
    (15, '2026-11-15 13:15:00', 'Completed', 'Cash', NULL, 4),
    (16, '2026-11-15 15:40:00', 'Completed', 'Card', 5, 4),

    (17, '2026-11-16 12:10:00', 'Completed', 'Cash', 6, NULL),
    (18, '2026-11-16 17:45:00', 'Completed', 'Card', 8, NULL),
    (19, '2026-11-16 18:30:00', 'Cancelled', NULL, 4, NULL),
    (20, '2026-11-16 19:00:00', 'Open', NULL, 7, NULL);


-- Details
INSERT INTO Details
    (Order_Item_ID, Order_ID, Menu_Item_ID, Promotion_ID,
     Quantity, Unit_Price, Discount_Amount)
VALUES
    (1, 1, 3, 1, 2, 10.00, 2.00),
    (2, 1, 10, 2, 3, 5.00, 2.00),

    (3, 2, 1, NULL, 1, 12.00, 0.00),
    (4, 2, 8, NULL, 1, 3.00, 0.00),

    (5, 3, 3, 1, 1, 10.00, 2.00),
    (6, 3, 10, 2, 2, 5.00, 2.00),

    (7, 4, 4, NULL, 1, 9.00, 0.00),
    (8, 4, 11, NULL, 2, 7.00, 0.00),

    (9, 5, 2, NULL, 1, 11.00, 0.00),
    (10, 5, 9, NULL, 1, 3.00, 0.00),

    (11, 6, 1, NULL, 2, 12.00, 0.00),
    (12, 6, 6, NULL, 1, 4.00, 0.00),

    (13, 7, 4, 3, 2, 9.00, 0.90),
    (14, 7, 8, NULL, 2, 3.00, 0.00),

    (15, 8, 5, 3, 1, 8.00, 0.80),
    (16, 8, 11, NULL, 1, 7.00, 0.00),

    (17, 9, 3, 3, 2, 10.00, 1.00),
    (18, 9, 9, NULL, 2, 3.00, 0.00),

    (19, 10, 2, NULL, 1, 11.00, 0.00),
    (20, 10, 7, NULL, 1, 5.00, 0.00),

    (21, 11, 1, 4, 2, 12.00, 3.00),
    (22, 11, 10, 2, 2, 5.00, 2.00),

    (23, 12, 1, 4, 1, 12.00, 3.00),
    (24, 12, 8, NULL, 1, 3.00, 0.00),

    (25, 13, 5, NULL, 1, 8.00, 0.00),
    (26, 13, 10, 2, 3, 5.00, 2.00),

    (27, 14, 3, 1, 3, 10.00, 2.00),
    (28, 14, 10, 2, 4, 5.00, 2.00),

    (29, 15, 3, 1, 1, 10.00, 2.00),
    (30, 15, 8, NULL, 2, 3.00, 0.00),

    (31, 16, 4, NULL, 2, 9.00, 0.00),
    (32, 16, 10, 2, 2, 5.00, 2.00),

    (33, 17, 2, NULL, 1, 11.00, 0.00),
    (34, 17, 9, NULL, 1, 3.00, 0.00),

    (35, 18, 1, NULL, 1, 12.00, 0.00),
    (36, 18, 7, NULL, 1, 5.00, 0.00),

    (37, 19, 2, NULL, 1, 11.00, 0.00),
    (38, 20, 4, NULL, 1, 9.00, 0.00);

-- Part 5: Check the data
SELECT DATABASE();

SHOW TABLES;

SELECT * FROM Customer;

SELECT * FROM Menu;

SELECT * FROM Promotion;

SELECT * FROM Event;

SELECT * FROM Event_Promotion;

SELECT * FROM Orders ORDER BY Order_ID;

SELECT *,
       Quantity * (Unit_Price - Discount_Amount) AS Line_Total
FROM Details
ORDER BY Order_Item_ID;


-- Expected counts: Customer 10; Menu 12; Promotion 5; Event 5;
-- Event_Promotion 7; Orders 20; Details 38.
SELECT 'Customer' AS Table_Name, COUNT(*) AS Row_Count FROM Customer
UNION ALL
SELECT 'Menu', COUNT(*) FROM Menu
UNION ALL
SELECT 'Promotion', COUNT(*) FROM Promotion
UNION ALL
SELECT 'Event', COUNT(*) FROM Event
UNION ALL
SELECT 'Event_Promotion', COUNT(*) FROM Event_Promotion
UNION ALL
SELECT 'Orders', COUNT(*) FROM Orders
UNION ALL
SELECT 'Details', COUNT(*) FROM Details;


-- Orders without details: expected zero rows.
SELECT o.Order_ID
FROM Orders AS o
LEFT JOIN Details AS d
    ON o.Order_ID = d.Order_ID
WHERE d.Order_Item_ID IS NULL;

-- Part 6: Business questions

-- Query 1: Which menu items generate the most revenue from completed orders?
SELECT m.Menu_Item_ID,
       m.Item_Name,
       SUM(d.Quantity) AS Units_Sold,
       SUM(d.Quantity * (d.Unit_Price - d.Discount_Amount))
           AS Net_Sales_Revenue
FROM Menu m, Details d, Orders o
WHERE m.Menu_Item_ID = d.Menu_Item_ID
  AND d.Order_ID = o.Order_ID
  AND o.Order_Status = 'Completed'
GROUP BY m.Menu_Item_ID, m.Item_Name
ORDER BY Net_Sales_Revenue DESC;


-- Query 2: Which menu categories sell the most units on completed orders?
SELECT m.Category,
       SUM(d.Quantity) AS Units_Sold
FROM Menu m, Details d, Orders o
WHERE m.Menu_Item_ID = d.Menu_Item_ID
  AND d.Order_ID = o.Order_ID
  AND o.Order_Status = 'Completed'
GROUP BY m.Category
ORDER BY Units_Sold DESC, m.Category;


-- Query 3: Which customers have placed more than one completed order, and how much have they spent?
SELECT c.Customer_ID,
       c.First_Name,
       c.Last_Name,
       COUNT(DISTINCT o.Order_ID) AS Completed_Orders,
       SUM(d.Quantity * (d.Unit_Price - d.Discount_Amount))
           AS Total_Spent
FROM Customer c, Orders o, Details d
WHERE c.Customer_ID = o.Customer_ID
  AND o.Order_ID = d.Order_ID
  AND o.Order_Status = 'Completed'
GROUP BY c.Customer_ID, c.First_Name, c.Last_Name
HAVING COUNT(DISTINCT o.Order_ID) > 1
ORDER BY Total_Spent DESC, c.Customer_ID;


-- Query 4: How much completed sales revenue did Stan Tap generate on November 15, 2026?
SELECT DATE(o.Order_Date_Time) AS Sales_Date,
       SUM(d.Quantity * (d.Unit_Price - d.Discount_Amount))
           AS Net_Sales_Revenue
FROM Orders o, Details d
WHERE o.Order_ID = d.Order_ID
  AND o.Order_Status = 'Completed'
  AND DATE(o.Order_Date_Time) = '2026-11-15'
GROUP BY DATE(o.Order_Date_Time);


-- Query 5: How many completed walk-in orders have no customer recorded?
SELECT COUNT(*) AS Completed_Walk_In_Orders
FROM Orders
WHERE Customer_ID IS NULL
  AND Order_Status = 'Completed';


-- Query 6: Which available menu items cost more than the average available menu item?
SELECT Menu_Item_ID,
       Item_Name,
       Current_Price
FROM Menu
WHERE Availability_Status = 'Available'
  AND Current_Price > (
      SELECT AVG(Current_Price)
      FROM Menu
      WHERE Availability_Status = 'Available'
  )
ORDER BY Current_Price DESC;


-- Query 7: Which draft beer items generate the most revenue from completed orders?
SELECT m.Menu_Item_ID,
       m.Item_Name,
       SUM(d.Quantity) AS Units_Sold,
       SUM(d.Quantity * (d.Unit_Price - d.Discount_Amount))
           AS Net_Sales_Revenue
FROM Menu m, Details d, Orders o
WHERE m.Menu_Item_ID = d.Menu_Item_ID
  AND d.Order_ID = o.Order_ID
  AND o.Order_Status = 'Completed'
  AND m.Item_Name LIKE '%Draft Beer%'
GROUP BY m.Menu_Item_ID, m.Item_Name
ORDER BY Net_Sales_Revenue DESC;


-- Query 8: How many units and how much revenue come from appetizers and entrees on completed orders?
SELECT m.Category,
       SUM(d.Quantity) AS Units_Sold,
       SUM(d.Quantity * (d.Unit_Price - d.Discount_Amount))
           AS Net_Sales_Revenue
FROM Menu m, Details d, Orders o
WHERE m.Menu_Item_ID = d.Menu_Item_ID
  AND d.Order_ID = o.Order_ID
  AND o.Order_Status = 'Completed'
  AND m.Category IN ('Appetizer', 'Entree')
GROUP BY m.Category
ORDER BY Net_Sales_Revenue DESC;


-- Query 9: Which registered customers have never placed an order?
SELECT Customer_ID,
       First_Name,
       Last_Name,
       Email
FROM Customer
WHERE Customer_ID NOT IN (
    SELECT Customer_ID
    FROM Orders
    WHERE Customer_ID IS NOT NULL
)
ORDER BY Customer_ID;


-- Query 10: Which events generate the most revenue, and how many completed orders are associated with each?
SELECT e.Event_ID,
       e.Event_Name,
       COUNT(DISTINCT o.Order_ID) AS Completed_Orders,
       SUM(d.Quantity * (d.Unit_Price - d.Discount_Amount))
           AS Net_Sales_Revenue
FROM Event e, Orders o, Details d
WHERE e.Event_ID = o.Event_ID
  AND o.Order_ID = d.Order_ID
  AND o.Order_Status = 'Completed'
GROUP BY e.Event_ID, e.Event_Name
ORDER BY Net_Sales_Revenue DESC;

