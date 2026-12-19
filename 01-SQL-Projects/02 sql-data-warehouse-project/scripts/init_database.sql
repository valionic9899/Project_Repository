/* 
====================================================================================

	CREATE DATABASE AND SCHEMAS

====================================================================================



WARNING: 
		Running the script will drop the entire 'DataWarehouse' database if it Exists.
		All data in the database will be permanently deleted. Proceed with CAUTION
		and ensure you have proper backups before running the script 
*/

USE master;
GO
	

-- Drop recreate the 'DataWarehouse' database
IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'DataWarehouse')
BEGIN 
	ALTER DATABASE DataWarehouse SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
	DROP DATABASE DataWarehouse;
END;
GO

-- Create database 'DataWarehouse'

CREATE DATABASE DataWarehouse;

USE DataWarehouse;

-- Create database 'bronze SCHEMA'

CREATE SCHEMA bronze;
GO

-- Create database 'silver SCHEMA'

CREATE SCHEMA silver;
GO

-- Create database 'gold SCHEMA'

CREATE SCHEMA gold;
GO