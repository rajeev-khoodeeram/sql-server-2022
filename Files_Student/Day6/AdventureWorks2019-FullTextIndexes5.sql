USE AdventureWorks2016
GO
SELECT ProductDescriptionID, Description FROM Production.ProductDescription
WHERE CONTAINS(Description, '"al*"');

