CREATE DATABASE supply_chain_analysis;
USE supply_chain_analysis;
USE supply_chain_analysis;

DROP TABLE IF EXISTS inventory_data;
USE supply_chain_analysis;

DESCRIBE inventory_data;
SELECT COUNT(*) AS total_rows
FROM inventory_data;
USE supply_chain_analysis;

DROP TABLE IF EXISTS inventory_data;
CREATE TABLE inventory_data (
    Date DATE,
    Region VARCHAR(50),
    Category VARCHAR(50),
    Supplier VARCHAR(50),
    Warehouse VARCHAR(50),
    `Order Status` VARCHAR(50),
    `Units Sold` INT,
    `Inventory Level` INT,
    `Transportation Cost` DECIMAL(15,2),
    `Order Accuracy` BOOLEAN,
    `Lead Time (Days)` INT,
    Backorder BOOLEAN,
    `Cost of Goods Sold (COGS)` DECIMAL(15,2),
    `Average Inventory` DECIMAL(15,2),
    `Warehouse Capacity` INT,
    `Inventory Utilization %` DECIMAL(10,2),
    `Inventory to Sales Ratio` DECIMAL(10,2)
);
SHOW DATABASES;

USE supply_chain_analysis;

SHOW TABLES;

SELECT COUNT(*) AS Total_Rows

FROM inventory_data;

SELECT *
FROM inventory_data
LIMIT 10;

SELECT CURRENT_USER();

DESCRIBE inventory_data;
SELECT SUM(`Units Sold`) AS Total_Units_Sold
FROM inventory_data;
SELECT @@local_infile;
SET GLOBAL local_infile = 1;
SELECT @@local_infile;
USE supply_chain_analysis;

SHOW TABLES;
SELECT COUNT(*) AS Total_Rows
FROM inventory_data;
ALTER TABLE inventory_data
MODIFY `Order Accuracy` INT,
MODIFY Backorder INT;
DESCRIBE inventory_data;
SELECT COLUMN_NAME, DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'supply_chain_analysis'
  AND TABLE_NAME = 'inventory_data'
  AND COLUMN_NAME = 'Order Accuracy';
USE supply_chain_analysis;

ALTER TABLE inventory_data
MODIFY `Order Accuracy` VARCHAR(10),
MODIFY Backorder VARCHAR(10);
DESCRIBE inventory_data;
-------------------------
USE supply_chain_analysis;

SELECT COUNT(*) AS Total_Rows
FROM inventory_data;
SELECT *
FROM inventory_data
LIMIT 10;
SELECT SUM(`Units Sold`) AS Total_Units_Sold
FROM inventory_data;
SELECT SUM(`Cost of Goods Sold (COGS)`) AS Total_COGS
FROM inventory_data;
SELECT SUM(`Transportation Cost`) AS Total_Transportation_Cost
FROM inventory_data;
SELECT AVG(`Average Inventory`) AS Average_Inventory
FROM inventory_data;
SELECT AVG(`Lead Time (Days)`) AS Average_Lead_Time
FROM inventory_data;
SELECT COUNT(*) AS Total_Backorders
FROM inventory_data
WHERE Backorder = 'True';
SELECT 
    AVG(Backorder = 'True') * 100 AS Backorder_Rate
FROM inventory_data;
SELECT 
    AVG(`Order Accuracy` = 'True') * 100 AS Order_Accuracy_Rate
FROM inventory_data;
SELECT 
    Region,
    SUM(`Units Sold`) AS Total_Units_Sold
FROM inventory_data
GROUP BY Region
ORDER BY Total_Units_Sold DESC;
SELECT 
    Category,
    SUM(`Units Sold`) AS Total_Units_Sold
FROM inventory_data
GROUP BY Category
ORDER BY Total_Units_Sold DESC;
SELECT 
    Warehouse,
    SUM(`Inventory Level`) AS Total_Inventory
FROM inventory_data
GROUP BY Warehouse
ORDER BY Total_Inventory DESC;
SELECT 
    Region,
    SUM(`Transportation Cost`) AS Total_Transportation_Cost
