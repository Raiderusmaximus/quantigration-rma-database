-- ============================================================
-- Quantigration RMA Database — Query Collection
-- Author: Joe Villicano
-- Course: DAD-220 | Southern New Hampshire University
-- ============================================================

USE QuantigrationUpdates;

-- ─────────────────────────────────────────
-- QUERY 1: Count of orders for customers
--          in Framingham, Massachusetts
-- Result: 505 records
-- ─────────────────────────────────────────
SELECT COUNT(*)
FROM Orders
JOIN Collaborators ON Orders.CollaboratorID = Collaborators.CollaboratorID
WHERE Collaborators.City = 'Framingham'
AND Collaborators.State = 'Massachusetts';

-- ─────────────────────────────────────────
-- QUERY 2: All customers in Massachusetts
-- Result: 982 records
-- ─────────────────────────────────────────
SELECT *
FROM Collaborators
WHERE State = 'Massachusetts';

-- ─────────────────────────────────────────
-- QUERY 3: Insert four new records
-- ─────────────────────────────────────────

-- Insert into Collaborators (formerly Customers)
INSERT INTO Collaborators (CollaboratorID, FirstName, LastName, StreetAddress, City, State, ZipCode, Telephone)
VALUES
(100004, 'Luke',     'Skywalker', '15 Maiden Lane',         'New York',   'New York',       '10222', '212-555-1234'),
(100005, 'Winston',  'Smith',     '123 Sycamore Street',    'Greensboro', 'North Carolina', '27401', '919-555-6623'),
(100006, 'MaryAnne', 'Jenkins',   '1 Coconut Way',          'Jupiter',    'Florida',        '33458', '321-555-8907'),
(100007, 'Janet',    'Williams',  '55 Redondo Beach Blvd',  'Torrence',   'California',     '90501', '310-555-5678');

-- Insert into Orders
INSERT INTO Orders (OrderID, CollaboratorID, SKU, Description)
VALUES
(1204305, 100004, 'ADV-24-10C', 'Advanced Switch 10GigE Copper 24 port'),
(1204306, 100005, 'ADV-48-10F', 'Advanced Switch 10 GigE Copper/Fiber 44 port copper 4 port fiber'),
(1204307, 100006, 'ENT-24-10F', 'Enterprise Switch 10GigE SFP+ 24 Port'),
(1204308, 100007, 'ENT-48-10F', 'Enterprise Switch 10GigE SFP+ 48 port');

-- ─────────────────────────────────────────
-- QUERY 4: Count customers in Woonsocket, RI
-- Result: 7 records
-- ─────────────────────────────────────────
SELECT COUNT(*)
FROM Collaborators
WHERE City = 'Woonsocket'
AND State = 'Rhode Island';

-- ─────────────────────────────────────────
-- UPDATE: RMA record for OrderID 5175
-- Status: Pending → Complete
-- Step:   Awaiting customer Documentation → Credit Customer Account
-- ─────────────────────────────────────────

-- Check current values
SELECT Status, Step FROM RMA WHERE OrderID = 5175;

-- Apply update
UPDATE RMA
SET Status = 'Complete', Step = 'Credit Customer Account'
WHERE OrderID = 5175;

-- Verify update
SELECT Status, Step FROM RMA WHERE OrderID = 5175;

-- ─────────────────────────────────────────
-- DELETE: All RMA records with Reason = Rejected
-- Result: 596 records deleted
-- ─────────────────────────────────────────
DELETE FROM RMA WHERE Reason = 'Rejected';

-- ─────────────────────────────────────────
-- EXPORT: Orders table to CSV output file
-- Result: 37,998 rows exported
-- ─────────────────────────────────────────
SELECT * FROM Orders
INTO OUTFILE '/home/codio/workspace/orders_output.csv'
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n';
