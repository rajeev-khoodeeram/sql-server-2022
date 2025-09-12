USE Adventureworks2016
GO
SELECT
	EPH.BusinessEntityID,
	EPH.Rate,
	EPH.RateChangeDate
FROM HumanResources.EmployeePayHistory EPH
WHERE EPH.RateChangeDate = 
(
	SELECT MAX(EPH1.RateChangeDate)
	FROM HumanResources.EmployeePayHistory EPH1
	WHERE EPH1.BusinessEntityID = EPH.BusinessEntityID
)