# MediChain: Pharmacy Drug Authenticity & Expiry Tracking Network

A relational database project that protects the pharmacy supply chain from fake, expired and recalled medicines. Every medicine batch can be verified, tracked and acted upon from one MySQL database.

Made by **Team SchemaSquad** for **CSE 212 – Database Systems Lab**, Department of CSE, University of Asia Pacific.

## Problem

In many pharmacies the identity of a medicine batch, its expiry date, its recall status and its stock are checked by hand, so mistakes are easy and dangerous. MediChain keeps all of this in one database so that:

- a batch can be verified with its batch number and a unique authenticity code
- expired and near-expiry batches are found automatically
- a recalled batch can be traced to every pharmacy that holds it
- low stock and the money lost on expired stock are calculated

## Features

| Feature | How it is done |
|---------|----------------|
| Authenticity Verification | Stored procedure `sp_VerifyBatch` checks the batch number and authenticity code |
| Expiry Status Engine | Each batch is labelled Safe, Near Expiry (90 days or less) or Expired; also saved as the view `vw_ExpiryStatus` |
| FEFO dispensing | First Expiry, First Out: the batch that expires earliest is sold first |
| Recall Propagation | Trigger `trg_Recall_AfterInsert` sets the batch status to Recalled when a recall is added |
| Automatic stock update | Trigger `trg_Sale_AfterInsert` reduces the stock quantity when a sale is added |
| Low-Stock Reorder Alert | Finds stock below the reorder level and suggests a reorder quantity |
| Expiry-Loss Calculator | Money lost on expired stock = Quantity x Unit Price |
| Data integrity | Primary keys, foreign keys, UNIQUE, NOT NULL, CHECK and ENUM constraints |

## Technologies Used

- **Database:** MySQL 8.0
- **Tool:** MySQL Workbench
- **Language:** SQL (DDL, DML, joins, GROUP BY, HAVING, CASE, views, stored procedure, triggers)

## Database Design

The database is named `groupschemasquad` and has 10 tables. All relationships are one-to-many.

| Table | What it stores |
|-------|----------------|
| Manufacturer, Supplier, Pharmacy | The independent parties of the supply chain |
| User | Pharmacy staff (Admin, Pharmacist, Staff) |
| Drug | Medicines, linked to a manufacturer |
| Batch | Batches of a drug, with batch number, authenticity code, dates and status |
| Stock | Quantity of a batch held by a pharmacy, with the reorder level |
| Sale | Sales from a stock record |
| Recall | Recall records of a batch |
| Alert | NearExpiry, Expired and LowStock alerts |

> The column names `Contect` and `Adress` are spelled this way in the database on purpose.

## SQL Operations (26)

The script `sql/medichain.sql` creates the tables, inserts the sample data and runs 26 operations:

- **Easy (10):** E1 SELECT *, E2 selected columns, E3 WHERE, E4 ORDER BY, E11 INSERT, E12 UPDATE, E13 DELETE, E14 AND / OR, E15 aggregate functions, E18 ALTER TABLE
- **Medium (10):** M1 JOIN, M3 LEFT JOIN, M4 GROUP BY, M6 HAVING, M9 Expiry Status Engine (CASE + DATEDIFF), M11 expired batches, M12 low-stock reorder alert, M17 unsold stock, M18 stock value per pharmacy, M19 batches per supplier and drugs per manufacturer
- **Advanced (6):** A1 Expiry-Loss Calculator, A2 FEFO, A7 view, A9 stored procedure for verification, A11 trigger for sales, A13 trigger for recalls

## Project Structure

```
medichain-pharmacy-drug-tracking/
├── README.md
├── sql/
│   └── medichain.sql
└── docs/
    └── MediChain_schemasquad.pptx
```

## How to Run

1. Install MySQL Server 8.0 and MySQL Workbench.
2. Open MySQL Workbench and connect to your local server.
3. Go to **File > Open SQL Script** and choose `sql/medichain.sql`.
4. Click the lightning icon to run the whole script.

> **Warning:** the script starts with `DROP DATABASE IF EXISTS groupschemasquad;`. If you already have a database with this name, it will be deleted. Rename the database in the script if needed.

> Many queries use `CURDATE()`, so their results (days left, expired batches, expiry loss, FEFO order) depend on the date you run the script.

## Sample Results

These results were taken when the script was run in November 2026:

| Operation | Result |
|-----------|--------|
| Verification (A9) | A correct batch number and code returns AUTHENTIC, a wrong code returns FAKE / NOT FOUND |
| Sale trigger (A11) | A test sale of 5 units reduced stock 9 from 25 to 20 |
| Recall trigger (A13) | A test recall changed batch 5 from Active to Recalled |
| Expiry-Loss (A1) | 2 expired batches (BN-1006, BN-1007), total loss 1,440 |

## Limitations

- There is no frontend. All operations are run as SQL.
- Most of the data is synthetic sample data.
- The expiry status is calculated when a query runs. It is not updated automatically in the Batch table.
- Passwords in the sample data are stored as plain text. A real system must store hashed passwords.

## Future Work

- Connect the database to a web or mobile application.
- QR-code or barcode scanning to verify a pack.
- Scheduled events for daily status updates, and SMS or email alerts.
- Hashed passwords and role-based access control.

## Documentation

- [Project presentation (PPTX)](docs/MediChain_schemasquad.pptx)
