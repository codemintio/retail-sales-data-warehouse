/*
===============================================================================
Project      : Retail Sales Data Warehouse
Script Name  : init_database.sql
Description  : Creates the DataWarehouse database and initializes the
               Bronze, Silver, and Gold schemas.

Operations:
    1. Checks whether the DataWarehouse database already exists.
    2. Drops the existing database if found.
    3. Creates a fresh DataWarehouse database.
    4. Creates the bronze, silver, and gold schemas.

WARNING:
    This script permanently deletes the existing DataWarehouse database
    and all its data before recreating it. Ensure you have proper backups
    before executing this script.
===============================================================================
*/

-- Step 1: Switch to the master database.
-- Database creation and deletion operations are performed from master.
USE master;
GO

-- Step 2: Check whether the DataWarehouse database already exists.
IF EXISTS
(
    SELECT 1
    FROM sys.databases
    WHERE name = 'DataWarehouse'
)
BEGIN
    -- Allow only one connection to the database.
    -- Rollback IMMEDIATE terminates existing connections and rolls back
    -- their uncommitted transactions.
    ALTER DATABASE DataWarehouse
    SET SINGLE_USER WITH ROLLBACK IMMEDIATE;

    -- Delete the existing DataWarehouse database.
    DROP DATABASE DataWarehouse;
END;
GO

-- Step 3: Create a fresh DataWarehouse database.
CREATE DATABASE DataWarehouse;
GO

-- Step 4: Switch to the newly created database.
USE DataWarehouse;
GO

-- Step 5: Create the Bronze schema.
-- Stores raw data directly from source systems.
CREATE SCHEMA bronze;
GO

-- Step 6: Create the Silver schema.
-- Stores cleaned and transformed data.
CREATE SCHEMA silver;
GO

-- Step 7: Create the Gold schema.
-- Stores business-ready data for reporting and analysis.
CREATE SCHEMA gold;
GO
