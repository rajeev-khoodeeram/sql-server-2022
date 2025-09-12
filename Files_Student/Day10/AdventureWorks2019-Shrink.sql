USE AdventureWorks2016
GO
SELECT file_id, name, physical_name, size FROM sys.database_files
GO

DBCC SHRINKDATABASE (AdventureWorks2016, 0)
GO

SELECT file_id, name, physical_name, size FROM sys.database_files
GO