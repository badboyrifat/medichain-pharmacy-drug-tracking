-- =====================================================================
-- MediChain : Pharmacy Drug Authenticity & Expiry Tracking Network
-- TEAM     : SchemaSquad
-- DATABASE : groupschemasquad
-- FILE     : FULL SCRIPT
--            Part 1 = Create database and 10 tables
--            Part 2 = Insert sample data
--            Part 3 = 26 operations (Easy 10, Medium 10, Advanced 6)
-- =====================================================================

-- ############################ PART 1 : TABLES ############################

DROP DATABASE IF EXISTS groupschemasquad;
CREATE DATABASE groupschemasquad;
USE groupschemasquad;

create table Manufacturer(
    ManufacturerId int primary key,
    Name varchar(160) not null,
    LicenseNO varchar(50) unique not null,
    Contect varchar(40),
    Adress varchar(300)
);

create table Supplier(
    SupplierId int primary key,
    Name varchar(150) not null,
    LicenseNO varchar(50) unique not null,
    Contect varchar(40),
    Adress varchar(300)
);

create table Pharmacy(
    PharmacyId int primary key,
    Name varchar(160) not null,
    LicenseNO varchar(50) unique not null,
    Contect varchar(40),
    Adress varchar(300)
);

create table User(
    UserId int primary key,
    PharmacyId int not null,
    Name varchar(160) not null,
    Role enum('Admin','Pharmacist','Staff') not null,
    Username varchar(50) unique not null,
    Password varchar(250) not null,
    Contect varchar(40),
    foreign key(PharmacyId) references Pharmacy(PharmacyId)
);

create table Drug(
    DrugId int primary key,
    ManufacturerId int not null,
    Name varchar(160) not null,
    GenericName varchar(150),
    Category varchar(100),
    UnitPrice double not null,
    foreign key(ManufacturerId) references Manufacturer(ManufacturerId)
);

create table Batch(
    BatchId int primary key,
    DrugId int not null,
    SupplierId int not null,
    BatchNumber varchar(50) unique not null,
    AuthenticityCode varchar(150) unique not null,
    Mfgdate date not null,
    Expirydate date not null,
    status enum('Active','Expired','Recalled') not null default 'Active',
    foreign key(DrugId) references Drug(DrugId),
    foreign key(SupplierId) references Supplier(SupplierId),
    check(Expirydate > Mfgdate)
);

create table Stock(
    StockId int primary key,
    BatchId int not null,
    PharmacyId int not null,
    Quantity int not null,
    ReorderLevel int not null,
    foreign key(BatchId) references Batch(BatchId),
    foreign key(PharmacyId) references Pharmacy(PharmacyId)
);

create table Sale(
    SaleId int primary key,
    StockId int not null,
    UserId int not null,
    Quantity int not null,
    SaleDate date not null,
    TotalAmount decimal(10,2) not null,
    foreign key(StockId) references Stock(StockId),
    foreign key(UserId) references User(UserId)
);

create table Recall(
    RecallId int primary key,
    BatchId int not null,
    Reason varchar(300) not null,
    RecallDate date not null,
    foreign key(BatchId) references Batch(BatchId)
);

create table Alert(
    AlertId int primary key,
    BatchId int not null,
    AlertType enum('NearExpiry','Expired','LowStock') not null,
    Message varchar(300) not null,
    AlertDate date not null,
    foreign key(BatchId) references Batch(BatchId)
);

-- ############################ PART 2 : SAMPLE DATA ############################

-- Insert 10 manufacturers.
INSERT INTO Manufacturer VALUES (1,'Zenith Pharmaceuticals Ltd','MFG-1001','01711000001','Tongi, Gazipur');
INSERT INTO Manufacturer VALUES (2,'Alpha Remedies Ltd','MFG-1002','01711000002','Narayanganj');
INSERT INTO Manufacturer VALUES (3,'BioCure Laboratories','MFG-1003','01711000003','Savar, Dhaka');
INSERT INTO Manufacturer VALUES (4,'Medico Life Sciences','MFG-1004','01711000004','Rupganj, Narayanganj');
INSERT INTO Manufacturer VALUES (5,'Nova Health Care Ltd','MFG-1005','01711000005','Gazipur Sadar');
INSERT INTO Manufacturer VALUES (6,'Eastern Drugs Ltd','MFG-1006','01711000006','Gopalganj');
INSERT INTO Manufacturer VALUES (7,'Sunrise Pharma Ltd','MFG-1007','01711000007','Bogura');
INSERT INTO Manufacturer VALUES (8,'Orion Medicare Ltd','MFG-1008','01711000008','Kaliakair, Gazipur');
INSERT INTO Manufacturer VALUES (9,'Delta Lifecare Ltd','MFG-1009','01711000009','Cumilla');
INSERT INTO Manufacturer VALUES (10,'Pioneer Biotech Ltd','MFG-1010','01711000010','Narsingdi');

-- Display all manufacturers to confirm the insert.
SELECT * FROM Manufacturer;

-- Insert 10 suppliers.
INSERT INTO Supplier VALUES (1,'Rahman Pharma Distribution','SUP-2001','01811000001','Mitford, Dhaka');
INSERT INTO Supplier VALUES (2,'Dhaka Medi Supply','SUP-2002','01811000002','Mirpur, Dhaka');
INSERT INTO Supplier VALUES (3,'Padma Drug House','SUP-2003','01811000003','Bangshal, Dhaka');
INSERT INTO Supplier VALUES (4,'Karnaphuli Traders','SUP-2004','01811000004','Agrabad, Chattogram');
INSERT INTO Supplier VALUES (5,'Surma Health Supply','SUP-2005','01811000005','Zindabazar, Sylhet');
INSERT INTO Supplier VALUES (6,'Rupsha Medical Agency','SUP-2006','01811000006','Khulna Sadar');
INSERT INTO Supplier VALUES (7,'Meghna Pharma Traders','SUP-2007','01811000007','Narayanganj');
INSERT INTO Supplier VALUES (8,'Teesta Drug Distributors','SUP-2008','01811000008','Rangpur');
INSERT INTO Supplier VALUES (9,'Jamuna Medi Link','SUP-2009','01811000009','Bogura');
INSERT INTO Supplier VALUES (10,'Shapla Healthcare Supply','SUP-2010','01811000010','Rajshahi');

-- Display all suppliers to confirm the insert.
SELECT * FROM Supplier;

-- Insert 10 pharmacies.
INSERT INTO Pharmacy VALUES (1,'HealthPlus Pharmacy','PH-3001','01911000001','Dhanmondi, Dhaka');
INSERT INTO Pharmacy VALUES (2,'CareWell Pharmacy','PH-3002','01911000002','Uttara, Dhaka');
INSERT INTO Pharmacy VALUES (3,'LifeLine Pharmacy','PH-3003','01911000003','Gulshan, Dhaka');
INSERT INTO Pharmacy VALUES (4,'City Medicine Corner','PH-3004','01911000004','Mirpur, Dhaka');
INSERT INTO Pharmacy VALUES (5,'Green Cross Pharmacy','PH-3005','01911000005','Banani, Dhaka');
INSERT INTO Pharmacy VALUES (6,'Aroggo Pharmacy','PH-3006','01911000006','Mohammadpur, Dhaka');
INSERT INTO Pharmacy VALUES (7,'Shuvo Medicine Store','PH-3007','01911000007','Badda, Dhaka');
INSERT INTO Pharmacy VALUES (8,'Metro Drug Point','PH-3008','01911000008','Motijheel, Dhaka');
INSERT INTO Pharmacy VALUES (9,'Sheba Pharmacy','PH-3009','01911000009','Bashundhara, Dhaka');
INSERT INTO Pharmacy VALUES (10,'Noor Medicine Hall','PH-3010','01911000010','Old Dhaka');

-- Display all pharmacies to confirm the insert.
SELECT * FROM Pharmacy;

-- Insert 10 users (one per pharmacy).
INSERT INTO User VALUES (1,1,'Rahim Uddin','Admin','rahim01','pass@1001','01511000001');
INSERT INTO User VALUES (2,2,'Karim Hossain','Pharmacist','karim02','pass@1002','01511000002');
INSERT INTO User VALUES (3,3,'Nusrat Jahan','Pharmacist','nusrat03','pass@1003','01511000003');
INSERT INTO User VALUES (4,4,'Tanvir Ahmed','Staff','tanvir04','pass@1004','01511000004');
INSERT INTO User VALUES (5,5,'Sadia Islam','Pharmacist','sadia05','pass@1005','01511000005');
INSERT INTO User VALUES (6,6,'Mahmudul Hasan','Admin','mahmud06','pass@1006','01511000006');
INSERT INTO User VALUES (7,7,'Farhana Akter','Staff','farhana07','pass@1007','01511000007');
INSERT INTO User VALUES (8,8,'Imran Khan','Pharmacist','imran08','pass@1008','01511000008');
INSERT INTO User VALUES (9,9,'Shirin Sultana','Pharmacist','shirin09','pass@1009','01511000009');
INSERT INTO User VALUES (10,10,'Abdul Karim','Admin','abdul10','pass@1010','01511000010');

-- Display all users to confirm the insert.
SELECT * FROM User;

-- Insert 10 drugs.
INSERT INTO Drug VALUES (1,1,'ZenCet 500','Paracetamol','Analgesic',1.50);
INSERT INTO Drug VALUES (2,2,'AlphaCef 250','Cefuroxime','Antibiotic',22.00);
INSERT INTO Drug VALUES (3,3,'BioAmox 500','Amoxicillin','Antibiotic',8.50);
INSERT INTO Drug VALUES (4,4,'MediPrazol 20','Omeprazole','Antacid',6.00);
INSERT INTO Drug VALUES (5,5,'NovaCet 10','Cetirizine','Antihistamine',3.00);
INSERT INTO Drug VALUES (6,6,'EasternMet 500','Metformin','Antidiabetic',4.00);
INSERT INTO Drug VALUES (7,7,'SunAtor 10','Atorvastatin','Cardiovascular',12.00);
INSERT INTO Drug VALUES (8,8,'OrionLos 50','Losartan','Antihypertensive',7.50);
INSERT INTO Drug VALUES (9,9,'DeltaVit C','Ascorbic Acid','Vitamin',2.50);
INSERT INTO Drug VALUES (10,10,'PioneerAzi 500','Azithromycin','Antibiotic',35.00);

-- Display all drugs to confirm the insert.
SELECT * FROM Drug;

-- Insert 10 batches.
INSERT INTO Batch VALUES (1,1,1,'BN-1001','AUTH-ZP-1001-X7K2','2025-01-10','2028-01-09','Active');
INSERT INTO Batch VALUES (2,2,2,'BN-1002','AUTH-AR-1002-M4P9','2025-03-15','2028-03-14','Active');
INSERT INTO Batch VALUES (3,3,3,'BN-1003','AUTH-BC-1003-Q8L1','2024-11-20','2026-11-19','Active');
INSERT INTO Batch VALUES (4,4,4,'BN-1004','AUTH-ML-1004-R5T3','2024-12-05','2026-12-04','Active');
INSERT INTO Batch VALUES (5,5,5,'BN-1005','AUTH-NH-1005-W2D6','2025-02-01','2027-01-05','Active');
INSERT INTO Batch VALUES (6,6,6,'BN-1006','AUTH-ED-1006-J9F4','2023-06-01','2026-05-31','Expired');
INSERT INTO Batch VALUES (7,7,7,'BN-1007','AUTH-SP-1007-C1V8','2023-09-10','2026-09-09','Expired');
INSERT INTO Batch VALUES (8,8,8,'BN-1008','AUTH-OM-1008-H7N2','2025-06-01','2028-05-31','Recalled');
INSERT INTO Batch VALUES (9,9,9,'BN-1009','AUTH-DL-1009-B3Z5','2025-08-12','2028-08-11','Active');
INSERT INTO Batch VALUES (10,10,10,'BN-1010','AUTH-PB-1010-G6Y1','2024-10-01','2026-12-31','Active');

-- Display all batches to confirm the insert.
SELECT * FROM Batch;

-- Insert 10 stock rows.
INSERT INTO Stock VALUES (1,1,1,500,100);
INSERT INTO Stock VALUES (2,2,2,300,80);
INSERT INTO Stock VALUES (3,3,3,200,50);
INSERT INTO Stock VALUES (4,4,4,40,50);
INSERT INTO Stock VALUES (5,5,5,150,40);
INSERT INTO Stock VALUES (6,6,6,120,30);
INSERT INTO Stock VALUES (7,7,7,80,20);
INSERT INTO Stock VALUES (8,8,8,60,20);
INSERT INTO Stock VALUES (9,9,9,25,30);
INSERT INTO Stock VALUES (10,10,10,90,25);

-- Display all stock rows to confirm the insert.
SELECT * FROM Stock;

-- Insert 10 sales.
INSERT INTO Sale VALUES (1,1,1,20,'2026-09-05',30.00);
INSERT INTO Sale VALUES (2,2,2,10,'2026-09-10',220.00);
INSERT INTO Sale VALUES (3,3,3,15,'2026-09-15',127.50);
INSERT INTO Sale VALUES (4,4,4,10,'2026-09-18',60.00);
INSERT INTO Sale VALUES (5,5,5,12,'2026-09-20',36.00);
INSERT INTO Sale VALUES (6,6,6,30,'2026-04-10',120.00);
INSERT INTO Sale VALUES (7,7,7,5,'2026-08-20',60.00);
INSERT INTO Sale VALUES (8,8,8,8,'2026-09-25',60.00);
INSERT INTO Sale VALUES (9,9,9,10,'2026-10-01',25.00);
INSERT INTO Sale VALUES (10,10,10,6,'2026-10-05',210.00);

-- Display all sales to confirm the insert.
SELECT * FROM Sale;

-- Insert 3 recall records.
INSERT INTO Recall VALUES (1,8,'Failed quality test - dissolution failure','2026-09-28');
INSERT INTO Recall VALUES (2,2,'Packaging contamination detected','2026-10-03');
INSERT INTO Recall VALUES (3,1,'Label mismatch found','2026-10-08');

-- Mark the recalled batches 1 and 2 as Recalled (batch 8 was inserted as Recalled).
UPDATE Batch SET status = 'Recalled' WHERE BatchId IN (1,2);

-- Display all recalls to confirm the insert.
SELECT * FROM Recall;

-- Insert 8 alerts.
INSERT INTO Alert VALUES (1,3,'NearExpiry','Batch BN-1003 expires on 2026-11-19','2026-10-12');
INSERT INTO Alert VALUES (2,4,'NearExpiry','Batch BN-1004 expires on 2026-12-04','2026-10-12');
INSERT INTO Alert VALUES (3,5,'NearExpiry','Batch BN-1005 expires on 2027-01-05','2026-10-12');
INSERT INTO Alert VALUES (4,10,'NearExpiry','Batch BN-1010 expires on 2026-12-31','2026-10-12');
INSERT INTO Alert VALUES (5,6,'Expired','Batch BN-1006 expired on 2026-05-31','2026-10-12');
INSERT INTO Alert VALUES (6,7,'Expired','Batch BN-1007 expired on 2026-09-09','2026-10-12');
INSERT INTO Alert VALUES (7,4,'LowStock','Stock below reorder level (40 < 50)','2026-10-12');
INSERT INTO Alert VALUES (8,9,'LowStock','Stock below reorder level (25 < 30)','2026-10-12');

-- Display all alerts to confirm the insert.
SELECT * FROM Alert;

-- ############################ PART 3 : OPERATIONS ############################


-- Disable Workbench "safe update" mode so UPDATE / DELETE can run.
SET SQL_SAFE_UPDATES = 0;

-- ---------------------------------------------------------------------
-- EXTRA SAMPLE DATA (needed to demonstrate LEFT JOIN and FEFO)
--   Manufacturer 11 has no drug yet (shows up in LEFT JOIN with 0 drugs).
--   Drug 3 gets two more batches in Pharmacy 3 (so FEFO has a choice).
--   New stock rows 11 and 12 have no sales yet.
-- ---------------------------------------------------------------------
INSERT INTO Manufacturer VALUES (11,'Apex Pharma Ltd','MFG-1011','01711000011','Dhaka EPZ');
INSERT INTO Batch VALUES (11,3,3,'BN-1011','AUTH-BC-1011-K3M7','2025-03-01','2027-03-01','Active');
INSERT INTO Batch VALUES (12,3,4,'BN-1012','AUTH-BC-1012-N6P2','2024-12-10','2026-12-10','Active');
INSERT INTO Stock VALUES (11,11,3,100,50);
INSERT INTO Stock VALUES (12,12,3,60,50);


-- #####################################################################
--  EASY LEVEL  (E1, E2, E3, E4, E11, E12, E13, E14, E15, E18)
-- #####################################################################

-- [E1] Easy | SELECT *
-- Display all rows and all columns of the Drug table.
SELECT * FROM Drug;

-- [E2] Easy | SELECT specific columns
-- Display only the name, generic name and unit price of every drug.
SELECT Name, GenericName, UnitPrice FROM Drug;

-- [E3] Easy | WHERE
-- Display only the drugs whose category is 'Antibiotic'.
SELECT DrugId, Name, GenericName, UnitPrice
FROM Drug
WHERE Category = 'Antibiotic';

-- [E4] Easy | ORDER BY
-- Display drugs sorted by unit price, most expensive first.
SELECT Name, Category, UnitPrice
FROM Drug
ORDER BY UnitPrice DESC;

-- [E11] Easy | INSERT
-- Add a new drug (DrugId 11) for manufacturer 1.
INSERT INTO Drug (DrugId, ManufacturerId, Name, GenericName, Category, UnitPrice)
VALUES (11, 1, 'ZenOmi 20', 'Esomeprazole', 'Antacid', 9.00);

-- Display the newly inserted drug to confirm the insert worked.
SELECT * FROM Drug WHERE DrugId = 11;

-- [E12] Easy | UPDATE
-- Change the unit price of drug 11 from 9.00 to 9.50.
UPDATE Drug SET UnitPrice = 9.50 WHERE DrugId = 11;

-- Display drug 11 to confirm the new price.
SELECT DrugId, Name, UnitPrice FROM Drug WHERE DrugId = 11;

-- [E13] Easy | DELETE
-- Remove drug 11 (it has no batch yet, so no foreign key blocks the delete).
DELETE FROM Drug WHERE DrugId = 11;

-- Display all drugs to confirm drug 11 is gone (10 rows should remain).
SELECT DrugId, Name FROM Drug ORDER BY DrugId;

-- [E14] Easy | AND / OR
-- Display antibiotics that cost more than 10, together with every vitamin.
SELECT Name, Category, UnitPrice
FROM Drug
WHERE (Category = 'Antibiotic' AND UnitPrice > 10)
   OR Category = 'Vitamin';

-- [E15] Easy | Aggregate functions (COUNT, SUM, AVG, MAX, MIN)
-- Show the total number of drugs and the sum, average, highest and lowest unit price.
SELECT COUNT(*) AS TotalDrugs,
       SUM(UnitPrice) AS TotalPrice,
       ROUND(AVG(UnitPrice), 2) AS AveragePrice,
       MAX(UnitPrice) AS HighestPrice,
       MIN(UnitPrice) AS LowestPrice
FROM Drug;

-- [E18] Easy | ALTER TABLE
-- Add a new column IsResolved to the Alert table (0 = open, 1 = resolved).
ALTER TABLE Alert ADD COLUMN IsResolved BOOLEAN NOT NULL DEFAULT 0;

-- Display the Alert table to confirm the new column was added.
SELECT AlertId, BatchId, AlertType, IsResolved FROM Alert;


-- #####################################################################
--  MEDIUM LEVEL  (M1, M3, M4, M6, M9, M11, M12, M17, M18, M19)
-- #####################################################################

-- [M1] Medium | JOIN
-- Display each batch together with the name of its drug and expiry date.
SELECT d.Name AS Drug, b.BatchNumber, b.Expirydate, b.status
FROM Batch b
JOIN Drug d ON b.DrugId = d.DrugId;

-- [M3] Medium | LEFT JOIN
-- Display every manufacturer with the number of drugs it makes
-- (a manufacturer with no drug still appears, with 0).
SELECT m.Name AS Manufacturer, COUNT(d.DrugId) AS TotalDrugs
FROM Manufacturer m
LEFT JOIN Drug d ON m.ManufacturerId = d.ManufacturerId
GROUP BY m.ManufacturerId, m.Name;

-- [M4] Medium | GROUP BY + COUNT
-- Display how many drugs exist in each category.
SELECT Category, COUNT(*) AS TotalDrugs
FROM Drug
GROUP BY Category;

-- [M6] Medium | HAVING
-- Display only the categories that have more than one drug.
SELECT Category, COUNT(*) AS TotalDrugs
FROM Drug
GROUP BY Category
HAVING COUNT(*) > 1;

-- [M9] Medium | CASE + DATEDIFF  (EXPIRY STATUS ENGINE)
-- Classify every batch as Expired, Near Expiry (90 days or less) or Safe.
SELECT b.BatchNumber, d.Name AS Drug, b.Expirydate,
       DATEDIFF(b.Expirydate, CURDATE()) AS DaysLeft,
       CASE
           WHEN b.Expirydate < CURDATE() THEN 'Expired'
           WHEN DATEDIFF(b.Expirydate, CURDATE()) <= 90 THEN 'Near Expiry'
           ELSE 'Safe'
       END AS ExpiryStatus
FROM Batch b
JOIN Drug d ON b.DrugId = d.DrugId
ORDER BY b.Expirydate;

-- [M11] Medium | WHERE with CURDATE
-- Display all batches whose expiry date has already passed.
SELECT b.BatchNumber, d.Name AS Drug, b.Expirydate
FROM Batch b
JOIN Drug d ON b.DrugId = d.DrugId
WHERE b.Expirydate < CURDATE();

-- [M12] Medium | Multi-table JOIN  (LOW-STOCK REORDER ALERT)
-- Display stock rows where the quantity is below the reorder level,
-- with a suggested quantity to reorder.
SELECT p.Name AS Pharmacy, d.Name AS Drug, b.BatchNumber,
       st.Quantity, st.ReorderLevel,
       (st.ReorderLevel * 2 - st.Quantity) AS SuggestedReorderQty
FROM Stock st
JOIN Pharmacy p ON st.PharmacyId = p.PharmacyId
JOIN Batch b    ON st.BatchId = b.BatchId
JOIN Drug d     ON b.DrugId = d.DrugId
WHERE st.Quantity < st.ReorderLevel;

-- [M17] Medium | LEFT JOIN + IS NULL
-- Display stock rows that have never been sold (no matching row in Sale).
SELECT st.StockId, d.Name AS Drug, b.BatchNumber, st.Quantity
FROM Stock st
LEFT JOIN Sale s ON st.StockId = s.StockId
JOIN Batch b     ON st.BatchId = b.BatchId
JOIN Drug d      ON b.DrugId = d.DrugId
WHERE s.SaleId IS NULL;

-- [M18] Medium | SUM with calculation
-- Display the total value of stock (Quantity x UnitPrice) held by each pharmacy.
SELECT p.Name AS Pharmacy, SUM(st.Quantity * d.UnitPrice) AS StockValue
FROM Stock st
JOIN Pharmacy p ON st.PharmacyId = p.PharmacyId
JOIN Batch b    ON st.BatchId = b.BatchId
JOIN Drug d     ON b.DrugId = d.DrugId
GROUP BY p.PharmacyId, p.Name
ORDER BY StockValue DESC;

-- [M19] Medium | LEFT JOIN + GROUP BY
-- Display how many batches each supplier has supplied.
SELECT sp.Name AS Supplier, COUNT(b.BatchId) AS BatchesSupplied
FROM Supplier sp
LEFT JOIN Batch b ON sp.SupplierId = b.SupplierId
GROUP BY sp.SupplierId, sp.Name;

-- [M19] Medium | LEFT JOIN + GROUP BY
-- Display how many drugs each manufacturer produces.
SELECT m.Name AS Manufacturer, COUNT(d.DrugId) AS DrugsProduced
FROM Manufacturer m
LEFT JOIN Drug d ON m.ManufacturerId = d.ManufacturerId
GROUP BY m.ManufacturerId, m.Name;


-- #####################################################################
--  ADVANCED LEVEL  (A1, A2, A7, A9, A11, A13)
-- #####################################################################

-- [A1] Advanced | JOIN + calculation  (EXPIRY-LOSS CALCULATOR)
-- Display the money lost on expired stock (Quantity x UnitPrice) per stock row.
SELECT p.Name AS Pharmacy, d.Name AS Drug, b.BatchNumber, b.Expirydate,
       st.Quantity, d.UnitPrice,
       (st.Quantity * d.UnitPrice) AS LossAmount
FROM Stock st
JOIN Pharmacy p ON st.PharmacyId = p.PharmacyId
JOIN Batch b    ON st.BatchId = b.BatchId
JOIN Drug d     ON b.DrugId = d.DrugId
WHERE b.Expirydate < CURDATE();

-- Display the total expiry loss across all pharmacies.
SELECT SUM(st.Quantity * d.UnitPrice) AS TotalExpiryLoss
FROM Stock st
JOIN Batch b ON st.BatchId = b.BatchId
JOIN Drug d  ON b.DrugId = d.DrugId
WHERE b.Expirydate < CURDATE();

-- [A2] Advanced | ORDER BY + LIMIT  (FEFO: First Expiry First Out)
-- List all sellable batches of drug 3 in pharmacy 3, earliest expiry first.
SELECT st.StockId, b.BatchNumber, b.Expirydate, st.Quantity
FROM Stock st
JOIN Batch b ON st.BatchId = b.BatchId
WHERE st.PharmacyId = 3
  AND b.DrugId = 3
  AND b.status = 'Active'
  AND b.Expirydate >= CURDATE()
  AND st.Quantity > 0
ORDER BY b.Expirydate ASC;

-- Pick the single batch that must be dispensed first (FEFO rule).
SELECT st.StockId, b.BatchNumber, b.Expirydate, st.Quantity
FROM Stock st
JOIN Batch b ON st.BatchId = b.BatchId
WHERE st.PharmacyId = 3
  AND b.DrugId = 3
  AND b.status = 'Active'
  AND b.Expirydate >= CURDATE()
  AND st.Quantity > 0
ORDER BY b.Expirydate ASC
LIMIT 1;

-- [A7] Advanced | VIEW
-- Create a view that stores the Expiry Status Engine query for reuse.
CREATE OR REPLACE VIEW vw_ExpiryStatus AS
SELECT b.BatchId, b.BatchNumber, d.Name AS DrugName, b.Expirydate,
       DATEDIFF(b.Expirydate, CURDATE()) AS DaysLeft,
       CASE
           WHEN b.Expirydate < CURDATE() THEN 'Expired'
           WHEN DATEDIFF(b.Expirydate, CURDATE()) <= 90 THEN 'Near Expiry'
           ELSE 'Safe'
       END AS ExpiryStatus
FROM Batch b
JOIN Drug d ON b.DrugId = d.DrugId;

-- Display only the Expired and Near Expiry batches using the view.
SELECT * FROM vw_ExpiryStatus
WHERE ExpiryStatus IN ('Expired', 'Near Expiry')
ORDER BY DaysLeft;

DELIMITER $$

-- [A9] Advanced | STORED PROCEDURE  (AUTHENTICITY VERIFICATION)
-- Create a procedure that checks BatchNumber + AuthenticityCode and returns
-- AUTHENTIC with batch details, or FAKE / NOT FOUND.
DROP PROCEDURE IF EXISTS sp_VerifyBatch$$
CREATE PROCEDURE sp_VerifyBatch(IN p_batch VARCHAR(50), IN p_code VARCHAR(150))
BEGIN
    IF EXISTS (SELECT 1 FROM Batch
               WHERE BatchNumber = p_batch AND AuthenticityCode = p_code) THEN
        SELECT 'AUTHENTIC' AS Result, d.Name AS Drug, b.BatchNumber,
               b.Expirydate, b.status
        FROM Batch b
        JOIN Drug d ON b.DrugId = d.DrugId
        WHERE b.BatchNumber = p_batch AND b.AuthenticityCode = p_code;
    ELSE
        SELECT 'FAKE / NOT FOUND' AS Result;
    END IF;
END$$

DELIMITER ;

-- Verify a batch with the correct authenticity code (should be AUTHENTIC).
CALL sp_VerifyBatch('BN-1001', 'AUTH-ZP-1001-X7K2');

-- Verify the same batch with a wrong code (should be FAKE / NOT FOUND).
CALL sp_VerifyBatch('BN-1001', 'AUTH-WRONG-CODE');

DELIMITER $$

-- [A11] Advanced | TRIGGER (AFTER INSERT)
-- Create a trigger that automatically reduces stock quantity when a sale is added.
DROP TRIGGER IF EXISTS trg_Sale_AfterInsert$$
CREATE TRIGGER trg_Sale_AfterInsert
AFTER INSERT ON Sale
FOR EACH ROW
BEGIN
    UPDATE Stock
    SET Quantity = Quantity - NEW.Quantity
    WHERE StockId = NEW.StockId;
END$$

DELIMITER ;

-- Show the quantity of stock 9 BEFORE the sale (expected 25).
SELECT StockId, Quantity FROM Stock WHERE StockId = 9;

-- Insert a test sale of 5 units from stock 9.
INSERT INTO Sale VALUES (11, 9, 9, 5, CURDATE(), 12.50);

-- Show the quantity of stock 9 AFTER the sale (trigger made it 20).
SELECT StockId, Quantity FROM Stock WHERE StockId = 9;

-- Clean up: delete the test sale.
DELETE FROM Sale WHERE SaleId = 11;

-- Clean up: restore the 5 units to stock 9.
UPDATE Stock SET Quantity = Quantity + 5 WHERE StockId = 9;

DELIMITER $$

-- [A13] Advanced | TRIGGER (AFTER INSERT)  (RECALL PROPAGATION)
-- Create a trigger that sets Batch.status to 'Recalled' whenever a Recall row is added.
DROP TRIGGER IF EXISTS trg_Recall_AfterInsert$$
CREATE TRIGGER trg_Recall_AfterInsert
AFTER INSERT ON Recall
FOR EACH ROW
BEGIN
    UPDATE Batch SET status = 'Recalled' WHERE BatchId = NEW.BatchId;
END$$

DELIMITER ;

-- Show the status of batch 5 BEFORE the recall (expected Active).
SELECT BatchId, BatchNumber, status FROM Batch WHERE BatchId = 5;

-- Insert a test recall for batch 5.
INSERT INTO Recall VALUES (4, 5, 'Test recall for demonstration', CURDATE());

-- Show the status of batch 5 AFTER the recall (trigger made it Recalled).
SELECT BatchId, BatchNumber, status FROM Batch WHERE BatchId = 5;

-- Clean up: delete the test recall.
DELETE FROM Recall WHERE RecallId = 4;

-- Clean up: set batch 5 back to Active.
UPDATE Batch SET status = 'Active' WHERE BatchId = 5;

-- =====================================================================
-- END OF FILE
-- =====================================================================