USE FileImportDB
GO
BULK INSERT FileImportDB..Exam FROM 'C:\ExamImportFile.txt'
GO
SELECT * FROM dbo.Exam