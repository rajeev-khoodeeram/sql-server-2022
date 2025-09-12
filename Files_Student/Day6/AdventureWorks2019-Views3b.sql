USE AdventureWorks2016
GO
CREATE VIEW v_CanadaCustomerAddress
AS
SELECT a.CustomerID, a.CustomerName, c.AddressLine1, c.AddressLine2, c.AddressLine3, c.City, d.StateProvince, c.PostalCode, e.Country
FROM lala.Customer a INNER JOIN lala.CustomerToCustomerAddress b ON a.CustomerID = b.CustomerID
INNER JOIN lala.CustomerAddress c ON B.CustomerAddressID = c.CustomerAddressID
INNER JOIN lala.StateProvince d ON c.StateProvinceID = d.StateProvinceID
INNER JOIN lala.Country e ON c.CountryID = e.CountryID
WHERE e.Country = 'Canada'
AND PrimaryAddressFlag = 1;