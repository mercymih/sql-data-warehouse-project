/* 
Create Database and Schemas
Script Purpose:
This script creates a new dataase named 'DataWarehouse' afer checking if it already exists. 
If the database exists, it is dropped and recreated Additionally, the script sets up three schemas 
within the database: 'bronze', 'sivler', and 'gold'.

WARNING:
Running the script will drop the entire 'DataEarehouse' database if it exists.
All data in the database will be permanently deleted. Proceed with caution 
and ensure you have backups before running this script.

*/

USE master;
GO
-- Drop and recreate the 'DataWarehouse' dtatabase
  IF EXISTS (SELECT 1 FROM sys.databases WHERE name='DataWarehouse')
  BEGIN
    ALTER DATABASE DataWarehouse SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE DataWarehouse;
  END;
  GO
  
-- Create the 'DataWarehouse' database 
CREATE DATABASE DataWarehouse;
GO
  
USE DataWarehouse
GO
  --- Create schemas
CREATE SCHEMA bronze;
GO
CREATE SCHEMA silver;
GO
CREATE SCHEMA gold;
GO


