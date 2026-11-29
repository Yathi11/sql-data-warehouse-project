/*
========================================
Create Database and Schemas
========================================

Script Purpose:
	This script creates a new database named 'DataWarehouse' after checking if it already exists.
	If the database exists, it is dropped and recreated. Additionally, the script sets up three schemas within the database:
	'bronze', 'siler', and 'gold'.

WARNING:
	Running this script will drop the entire 'DataWarwhouse' database if it exists.
	All data in the database will be permanently deleted. Proceed with caution and ensure you have proper backups before 
	running this scripts.
*/

USE master;
GO

--Drop and recreate the 'DataWarehouse' database
IF exists (SELECT 1 FROM sys.databases WHERE name='DataWarehouse')
BEGIN
	ALTER DATABASE DateWarehouse SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
	DROP DATABASE DateWarehouse;
END;
GO

--Create Database 'DataWarehouse'

create database DataWarehouse;

use DataWarehouse;

create schema bronze;
go

create schema silver;
go

create schema gold;
go
