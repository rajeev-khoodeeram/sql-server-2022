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

PIVOT
(
	MAX(Rate)
	FOR ChangeYear IN
	(
	[2006],
	[2007],
	[2008],
	[2009],
	[2010],
	[2011],
	[2012],
	[2013]
)
) AS Pvt