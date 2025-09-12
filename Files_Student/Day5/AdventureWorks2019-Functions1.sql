USE AdventureWorks2016
GO
CREATE FUNCTION dbo.GetModelNameForProduct (@ProductID int)
RETURNS nvarchar(50)
WITH EXECUTE AS CALLER
AS
BEGIN
	DECLARE @ModelName nvarchar(50)
	SELECT @ModelName = Production.ProductModel.Name
	FROM Production.Product INNER JOIN Production.ProductModel
	ON Production.Product.ProductModelID = Production.ProductModel.ProductModelID
	WHERE Production.Product.ProductID = @ProductID
	RETURN(@ModelName)
END;
GO

SELECT dbo.GetModelNameForProduct(717);
SELECT dbo.GetModelNameForProduct(666);