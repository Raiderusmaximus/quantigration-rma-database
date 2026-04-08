# Quantigration RMA Database

A relational MySQL database designed to manage **Return Merchandise Authorizations (RMAs)** for Quantigration, a networking equipment manufacturer. Built as part of DAD-220 at Southern New Hampshire University.

---

## 📋 Project Overview

Quantigration needed a database system to track defective or incorrect equipment being returned by customers. This project involved designing and implementing a full relational database from scratch — including schema design, data import, querying, and data manipulation.

**End users:** Warehouse shipping and receiving employees who process customer return shipments, assess equipment quality, identify missing parts, and route items to repair, scrap, or refurbishing.

---

## 🗂️ Database Schema

The schema follows a **one-to-many relational model** based on an Entity Relationship Diagram (ERD):

```
Collaborators (formerly Customers)
│
│── CollaboratorID (PK)
│── FirstName
│── LastName
│── StreetAddress
│── City
│── State
│── ZipCode
│── Telephone
│
└──► Orders
     │
     │── OrderID (PK)
     │── CollaboratorID (FK → Collaborators)
     │── SKU
     │── Description
     │
     └──► RMA
          │── RMAID (PK)
          │── OrderID (FK → Orders)
          │── Step
          │── Status
          │── Reason
```

---

## 📁 Files

| File | Description |
|------|-------------|
| `schema.sql` | Creates the database, all three tables, imports CSV data, and renames Customer → Collaborator |
| `queries.sql` | All queries including SELECT, INSERT, UPDATE, DELETE, and CSV export |

---

## 🔢 Data Summary

| Table | Records Imported |
|-------|-----------------|
| Collaborators (Customers) | 37,994 |
| Orders | 37,994 |
| RMA | 38,162 |

---

## 🛠️ Key Operations Performed

### Table Creation
Created three relational tables with primary keys and foreign key constraints matching the ERD blueprint.

### Data Import
Imported over **113,000 records** from CSV files using `LOAD DATA INFILE` with Windows-style `\r\n` line terminators.

### Queries
- **JOIN query** — Counted orders for customers in Framingham, MA → **505 records**
- **WHERE clause** — Selected all customers in Massachusetts → **982 records**
- **INSERT** — Added 4 new customer and order records
- **COUNT with WHERE** — Found customers in Woonsocket, RI → **7 records**

### Data Manipulation
- **UPDATE** — Changed RMA OrderID 5175 status from `Pending` to `Complete`
- **DELETE** — Removed 596 RMA records with `Reason = 'Rejected'`

### Schema Update
Renamed all instances of `Customer` → `Collaborator` using `ALTER TABLE` commands while preserving foreign key relationships.

### Data Export
Exported the full Orders table (37,998 rows) to a CSV file using `SELECT INTO OUTFILE`.

---

## 🧰 Tech Stack

- **Database:** MySQL 8.0
- **Environment:** Codio (cloud-based IDE)
- **Language:** SQL

---

## 👤 Author

**Joe Villicano**  
SNHU — DAD-220: Introduction to Structured Database Environments  
GitHub: [@raiderusmaximus](https://github.com/raiderusmaximus)
