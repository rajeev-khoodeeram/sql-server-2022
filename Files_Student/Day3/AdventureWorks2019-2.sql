USE Adventureworks2016
GO
CREATE TABLE lala.Customer
(CustomerID		int	IDENTITY(1,1),
CustomerName	varchar(50)	NOT NULL,
CreditLine	smallmoney	NULL,
OutstandingBalance smallmoney NULL,
AvailableCredit AS (CreditLine - OutstandingBalance),
CreationDate datetime NOT NULL)
CREATE TABLE lala.StateProvince
(StateProvinceID int IDENTITY(1,1),
StateProvince varchar(50) NOT NULL)
CREATE TABLE lala.Country
(CountryID int IDENTITY(1,1),
Country varchar(50) NOT NULL)