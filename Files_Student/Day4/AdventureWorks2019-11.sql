USE Adventureworks2016
GO
SELECT BusinessEntityID
INTO #SalariedEmployees
FROM HumanResources.Employee
WHERE SalariedFlag = 1

SELECT BusinessEntityID
FROM #SalariedEmployees