USE AdventureWorks2016
GO
CREATE FULLTEXT INDEX ON Production.ProductDescription (Description) KEY INDEX
PK_ProductDescription_ProductDescriptionID ON NewFTCatalog WITH CHANGE_TRACKING AUTO;
CREATE FULLTEXT INDEX ON Production.Document (Document TYPE COLUMN FileExtension) KEY INDEX
PK_Document_DocumentID ON NewFTCatalog WITH CHANGE_TRACKING AUTO;
