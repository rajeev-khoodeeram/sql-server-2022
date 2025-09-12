USE AdventureWorks2016
GO
SET TRANSACTION ISOLATION LEVEL SERIALIZABLE
GO
BEGIN TRANSACTION
UPDATE Production.PRoductInventory
SET Quantity = 400
WHERE ProductID = 1
AND LocationID = 1

SELECT Name, ReorderPoint, StandardCost
FROM Production.Product
WHERE ProductID = 1