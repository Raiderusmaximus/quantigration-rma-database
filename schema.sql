-- ============================================================
-- Quantigration RMA Database
-- Author: Joe Villicano
-- Course: DAD-220 | Southern New Hampshire University
-- Description: Relational database schema for managing
--              customer return merchandise authorizations (RMAs)
-- ============================================================

-- Create and select the database
CREATE DATABASE QuantigrationUpdates;
USE QuantigrationUpdates;

-- ─────────────────────────────────────────
-- TABLE: Collaborators (formerly Customers)
-- Primary Key: CollaboratorID
-- ─────────────────────────────────────────
CREATE TABLE Customers (
    CustomerID     INT          PRIMARY KEY,
    FirstName      VARCHAR(25),
    LastName       VARCHAR(25),
    StreetAddress  VARCHAR(50),
    City           VARCHAR(50),
    State          VARCHAR(25),
    ZipCode        VARCHAR(10),
    Telephone      VARCHAR(15)
);

-- ─────────────────────────────────────────
-- TABLE: Orders
-- Primary Key: OrderID
-- Foreign Key: CustomerID → Customers(CustomerID)
-- ─────────────────────────────────────────
CREATE TABLE Orders (
    OrderID       INT          PRIMARY KEY,
    CustomerID    INT,
    SKU           VARCHAR(20),
    Description   VARCHAR(75),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- ─────────────────────────────────────────
-- TABLE: RMA
-- Primary Key: RMAID
-- Foreign Key: OrderID → Orders(OrderID)
-- ─────────────────────────────────────────
CREATE TABLE RMA (
    RMAID    INT          PRIMARY KEY,
    OrderID  INT,
    Step     VARCHAR(50),
    Status   VARCHAR(15),
    Reason   VARCHAR(15),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);

-- ─────────────────────────────────────────
-- IMPORT CSV DATA
-- ─────────────────────────────────────────

LOAD DATA INFILE '/home/codio/workspace/customers.csv'
INTO TABLE Customers
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n';

LOAD DATA INFILE '/home/codio/workspace/orders.csv'
INTO TABLE Orders
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n';

LOAD DATA INFILE '/home/codio/workspace/rma.csv'
INTO TABLE RMA
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n';

-- ─────────────────────────────────────────
-- RENAME: Customer → Collaborator
-- (Company rebranding initiative)
-- ─────────────────────────────────────────
ALTER TABLE Customers RENAME TO Collaborators;
ALTER TABLE Collaborators RENAME COLUMN CustomerID TO CollaboratorID;
ALTER TABLE Orders DROP FOREIGN KEY orders_ibfk_1;
ALTER TABLE Orders RENAME COLUMN CustomerID TO CollaboratorID;
ALTER TABLE Orders ADD FOREIGN KEY (CollaboratorID) REFERENCES Collaborators(CollaboratorID);
