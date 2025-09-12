USE Adventureworks2016
GO
SELECT
	EPH.BusinessEntityID,
	EPH.Rate,
	EPH.RateChangeDate
FROM HumanResources.EmployeePayHistory EPH
