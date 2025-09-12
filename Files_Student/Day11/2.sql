--copy the ExamImportFile.txt to C:\ 
--run the command: bcp FileImportDB..Exam in "C:\ExamImportFile.txt" -T -c

USE FileImportDB
GO
SELECT * FROM dbo.Exam