USE AdventureWorks2016
GO
CREATE TRIGGER tddl_tabledropprevent
ON DATABASE
FOR DROP_TABLE
AS
PRINT 'Tables cannot be dropped!'
ROLLBACK;
GO

DROP TABLE Production.ProductAudit;

