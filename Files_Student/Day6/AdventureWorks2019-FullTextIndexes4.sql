USE AdventureWorks2016
GO
SELECT ProductDescriptionID, Description FROM Production.ProductDescription
WHERE FREETEXT(Description, 'alloy');

