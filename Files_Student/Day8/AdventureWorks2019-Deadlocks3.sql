--When you finish executing this code, go back to your 1(Deadlock) window 
--and type the following in the bottom of the window and execute it by
--highlighting it and pressing F5: SELECT * FROM Production.ProductInventory

USE AdventureWorks2016
GO
SET TRANSACTION ISOLATION LEVEL SERIALIZABLE
GO
SELECT ProductID, LocationID, Shelf, Bin, Quantity
FROM Production.ProductInventory
WHERE ProductID = 1
AND LocationID = 1