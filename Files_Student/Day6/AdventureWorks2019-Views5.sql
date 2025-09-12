USE AdventureWorks2016
GO
CREATE VIEW dbo.v_Customer
AS
SELECT CustomerID, CustomerNAme, CreditLine, AvailableCredit
FROM lala.Customer
WHERE CreditLine > 1000
WITH CHECK OPTION;
GO

INSERT INTO lala.Customer
(CustomerName, CreditLine)
VALUES('Customer1', 5000);

INSERT INTO dbo.v_Customer
(CustomerName, CreditLine)
VALUES('Customer2', 3000);

SELECT * FROM dbo.v_Customer
SELECT * FROM lala.Customer