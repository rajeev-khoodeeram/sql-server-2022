--Create a new database
CREATE DATABASE FileImportDB
GO

--Set Recovery mode to Bulk-logged
ALTER DATABASE FileImportDB SET RECOVERY BULK_LOGGED;
GO

--Create Table with 4 columns
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
USE FileImportDB
GO
IF EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Exam]') AND type in (N'U'))
DROP TABLE [dbo].[Exam]

CREATE TABLE [dbo].[Exam](
	[ExamID] [int] NULL,
	[ExamName] [varchar](50) NULL,
	[ExamDescription] [varchar](50) NULL,
	[ExamXML] [xml] NULL
) ON [PRIMARY]
