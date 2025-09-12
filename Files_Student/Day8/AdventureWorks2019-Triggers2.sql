USE AdventureWorks2016
GO
UPDATE Production.Product
SET name = 'HP'
WHERE name = 'Blade';
GO
SELECT * FROM Production.ProductAudit