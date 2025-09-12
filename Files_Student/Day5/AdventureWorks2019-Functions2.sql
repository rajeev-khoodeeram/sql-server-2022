USE AdventureWorks2016
GO
CREATE FUNCTION dbo.GetProductsForModelID (@ProductModelID int)
RETURNS @Products TABLE
(
ProductID int NOT NULL,
Name dbo.Name NOT NULL,
ProductNumber nvarchar(25) NOT NULL,
MakeFlag dbo.Flag NOT NULL,
FinishedGoodsFlag dbo.Flag NOT NULL,
Color nvarchar(15) NULL,
SafetyStockLevel smallint NOT NULL,
ReorderPoint smallint NOT NULL,
StandardCost money NOT NULL,
ListPrice money NOT NULL,
Size nvarchar(5) NULL,
SizeUnitMeasureCode nchar(3) NULL,
WeightUnitMeasureCode nchar(3) NULL,
Weight decimal(8, 2) NULL,
DaysToManufacture int NOT NULL,
ProductLine nchar(2) NULL,
Class nchar(2) NULL,
Style nchar(2) NULL,
ProductSubcategoryID int NULL,
ProductModelID int NULL,
SellStartDate datetime NOT NULL,
SellEndDate datetime NULL,
DiscontinuedDate datetime NULL,
rowguid uniqueidentifier NOT NULL,
ModifiedDate datetime NOT NULL
)
WITH EXECUTE AS CALLER
BEGIN
INSERT INTO @Products
SELECT PRoductID, Name, ProductNumber, MakeFlag, FinishedGoodsFlag, Color, SafetyStockLevel, ReorderPoint, StandardCost, ListPrice, Size, SizeUnitMeasureCode, WeightUnitMeasureCode, Weight, DaysToManufacture, ProductLine, Class, Style, ProductSubcategoryID, ProductModelID, SellStartDate, SellEndDate, DiscontinuedDate, rowguid, ModifiedDate
FROM Production.Product
WHERE Production.Product.ProductModelID = @ProductModelID
RETURN
END;
GO

SELECT * FROM dbo.GetProductsForModelID(6);
