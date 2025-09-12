--Create sample DB, put some crap in it and do a full backup of it:
CREATE DATABASE AwesomeDatabase
GO
ALTER DATABASE AwesomeDatabase SET RECOVERY FULL;
GO
USE AwesomeDatabase
GO

CREATE TABLE [dbo].[table1](
	[lala] [int] NULL,
	[po] [varchar](50) NULL,
	[noonoo] [varchar](50) NULL,
) ON [PRIMARY]

INSERT INTO dbo.table1
(lala, po, noonoo)
VALUES(1, 'first', 'line');

INSERT INTO dbo.table1
(lala, po, noonoo)
VALUES(2, 'second', 'line');

SELECT * FROM dbo.table1

BACKUP DATABASE AwesomeDatabase TO DISK = 'Z:\backups2\awesomedatabaseFULLbackup.bak'
GO