USE AdventureWorks2016
GO

CREATE PROCEDURE dbo.usp_UpdateEmployeeHireDateInefficiently
AS
DECLARE @NationalIDNumber int
DECLARE curemp CURSOR FOR SELECT NationalIDNumber FROM HumanResources.Employee
OPEN curemp
FETCH curemp INTO @NationalIDNumber 
WHILE @@FETCH_STATUS = 0
BEGIN
UPDATE HumanResources.Employee
SET HireDate = GETDATE()
WHERE NationalIDNumber  = @NationalIDNumber 
FETCH curemp INTO @NationalIDNumber 
END
CLOSE curemp
DEALLOCATE curemp
GO

CREATE PROCEDURE dbo.usp_UpdateEmployeeHireDateEfficiently
AS
DECLARE @now DATETIME
SET @now = GETDATE()
UPDATE HumanResources.Employee
SET HireDate = @now
GO

EXEC dbo.usp_UpdateEmployeeHireDateInefficiently
EXEC dbo.usp_UpdateEmployeeHireDateEfficiently
