-- @Author : Rajeev Khoodeeram

USE Project
GO
SELECT * FROM INFORMATION_SCHEMA.COLUMNS where TABLE_NAME='Employee'

SELECT * FROM HR.Employee

SELECT * FROM sys.indexes
WHERE object_id = 
(SELECT object_id FROM sys.objects WHERE name = 'Employee')

