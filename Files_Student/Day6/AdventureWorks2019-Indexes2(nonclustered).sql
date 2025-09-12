USE AdventureWorks2016
GO
CREATE NONCLUSTERED INDEX idx_city2 ON Person.Address(City) 
INCLUDE (AddressLine1, AddressLine2)
WHERE AddressLine2 IS NOT NULL
