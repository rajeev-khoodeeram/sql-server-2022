USE Adventureworks2016
GO
SELECT * FROM
(
SELECT
	BusinessEntityID,
	YEAR(RateChangeDate) AS ChangeYear,
	Rate
FROM HumanResources.EmployeePayHistory
) AS EmpRates