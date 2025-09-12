USE AdventureWorks2016
GO
CREATE VIEW v_UserInfoForIT
AS
SELECT NationalIDNumber, LoginID, JobTitle FROM HumanResources.Employee

