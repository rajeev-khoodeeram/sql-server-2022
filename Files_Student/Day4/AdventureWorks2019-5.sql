USE Adventureworks2016
GO
SELECT 
	BusinessEntityID,
	YEAR(RateChangeDate) AS ChangeYear,
	Rate
FROM HumanResources.EmployeePayHistory