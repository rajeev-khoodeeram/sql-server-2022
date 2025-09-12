--Create the C:\backup directory first before executing this file

--Do a full backup (usually 1 or more times per day)
BACKUP DATABASE AdventureWorks2016 TO DISK = 'D:\backup\aw.bak'
GO

--Change something in database
USE AdventureWorks2016
GO
UPDATE Production.Product
SET name = 'Gateway'
WHERE name = 'Reflector';
GO

--Do a log backup (optional, but usually several times per day)
BACKUP LOG AdventureWorks2016 TO DISK = 'D:\backup\aw.trn'
GO

--Change something else in database 
USE AdventureWorks2016
GO
UPDATE Production.Product
SET name = 'Dell'
WHERE name = 'Gateway';
GO

--Do a differential backup (optional, but usually several times per day)
BACKUP DATABASE AdventureWorks2016 TO DISK = 'D:\backup\awdiff.bak' WITH DIFFERENTIAL
GO
