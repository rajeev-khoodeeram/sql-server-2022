USE Adventureworks2016
GO
SELECT 
	CONVERT(CHAR(10), HireDate, 2),
	STR(VacationHours),
	REPLACE(LoginID, 'adventure-works\', '')
FROM HumanResources.Employee