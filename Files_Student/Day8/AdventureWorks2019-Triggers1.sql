USE AdventureWorks2016
GO
CREATE TABLE Production.ProductAudit
(
AuditID int identity(1,1) PRIMARY KEY,
ProductID int NOT NULL,
ListPriceBefore money NOT NULL,
ListPriceAfter money NOT NULL,
AuditDate datetime NOT NULL,
ChangeUser sysname NOT NULL
);
GO
CREATE TRIGGER tuid_ProductAudit
ON Production.Product
FOR UPDATE
AS
INSERT INTO Production.ProductAudit
(ProductID, ListPriceBefore, ListPriceAfter, AuditDate, ChangeUser)
SELECT INSERTED.ProductID, DELETED.ListPrice, INSERTED.ListPrice, getdate(), suser_sname()
FROM INSERTED INNER JOIN DELETED ON INSERTED.ProductID = DELETED.ProductID;