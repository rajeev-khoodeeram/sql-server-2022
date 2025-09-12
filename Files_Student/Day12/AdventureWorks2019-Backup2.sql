--Create D:\test directory first before running this file

ALTER DATABASE AdventureWorks2016
ADD FILEGROUP [FG1]
GO

ALTER DATABASE AdventureWorks2016
ADD FILE
(NAME = AW1DATA,
FILENAME = 'D:\test\FG1.ndf',
SIZE = 5MB)
TO FILEGROUP [FG1]
GO

USE AdventureWorks2016
GO
CREATE TABLE dbo.t1
(id INT,
v CHAR(1000) DEFAULT 'bbbb',) ON [FG1]
GO

--Do full backups of each filegroup separately
BACKUP DATABASE AdventureWorks2016 FILEGROUP = 'PRIMARY' TO DISK = 'D:\backup\awpri.bak'
GO
BACKUP DATABASE AdventureWorks2016 FILEGROUP = 'FG1' TO DISK = 'D:\backup\awfg1.bak'
GO

