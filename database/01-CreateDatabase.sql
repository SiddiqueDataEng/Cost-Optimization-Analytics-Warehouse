/*
 * Cost Optimization Analytics Warehouse
 * Project #59 - Complete Database Implementation
 * SQL Server 2008/2012
 * Technology: MSSQL, SSIS
 * Created: 2014
 */

USE master;
GO

IF EXISTS (SELECT name FROM sys.databases WHERE name = 'CostDW')
BEGIN
    ALTER DATABASE CostDW SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE CostDW;
END
GO

CREATE DATABASE CostDW
ON PRIMARY
(
    NAME = 'CostDW_Data',
    FILENAME = 'C:\SQLData\CostDW_Data.mdf',
    SIZE = 100MB,
    MAXSIZE = 5GB,
    FILEGROWTH = 10MB
)
LOG ON
(
    NAME = 'CostDW_Log',
    FILENAME = 'C:\SQLData\CostDW_Log.ldf',
    SIZE = 50MB,
    MAXSIZE = 1GB,
    FILEGROWTH = 5MB
);
GO

ALTER DATABASE CostDW SET RECOVERY SIMPLE;
ALTER DATABASE CostDW SET AUTO_UPDATE_STATISTICS ON;
GO

USE CostDW;
GO

PRINT 'Database CostDW created successfully';
PRINT 'Project: Cost Optimization Analytics Warehouse';
PRINT 'Description: Cost leakage identification';
GO
