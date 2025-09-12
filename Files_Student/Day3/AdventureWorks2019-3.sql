--create a new login on your server called woot
--next, create a new user within AdventureWorks2016 called woot that maps to this login

USE Adventureworks2016
GO
GRANT SELECT, INSERT, UPDATE, DELETE ON lala.Customer TO woot