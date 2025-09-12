USE AdventureWorks2016
GO
CREATE STATISTICS st_Gender ON HumanResources.Employee (Gender)
WITH FULLSCAN
GO

UPDATE STATISTICS HumanResources.Employee
WITH FULLSCAN
GO