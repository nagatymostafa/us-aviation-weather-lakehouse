IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = N'AviationDWH')
BEGIN
    CREATE DATABASE AviationDWH;
END
GO

USE AviationDWH;
GO

IF NOT EXISTS (SELECT * FROM sys.schemas WHERE name = N'staging')    EXEC('CREATE SCHEMA staging');
IF NOT EXISTS (SELECT * FROM sys.schemas WHERE name = N'gold')       EXEC('CREATE SCHEMA gold');
IF NOT EXISTS (SELECT * FROM sys.schemas WHERE name = N'quarantine') EXEC('CREATE SCHEMA quarantine');
IF NOT EXISTS (SELECT * FROM sys.schemas WHERE name = N'meta')       EXEC('CREATE SCHEMA meta');
GO
