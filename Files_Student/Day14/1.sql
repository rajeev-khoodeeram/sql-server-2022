--On Host A, create a new database called MirrorTest and put crap in it
CREATE DATABASE MirrorTest
GO
ALTER DATABASE MirrorTest SET RECOVERY FULL;
GO
USE MirrorTest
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