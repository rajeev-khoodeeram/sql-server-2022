--Creates a login on the SQL server for woot

CREATE LOGIN oobla WITH PASSWORD='secret'
GO

--Creates a user in the AdventureWorks database that maps to the woot login
USE AdventureWorks2016
GO
CREATE USER oobla FROM LOGIN oobla

--Grants permissions on the HR schema to woot (applies to all objects in schema)
GRANT SELECT ON SCHEMA::[HumanResources] TO [oobla]