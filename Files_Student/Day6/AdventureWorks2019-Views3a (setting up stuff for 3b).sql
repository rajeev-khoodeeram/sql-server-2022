USE Adventureworks2016
GO

CREATE SCHEMA lala 
CREATE TABLE lala.StateProvince
(StateProvinceID int IDENTITY(1,1) PRIMARY KEY CLUSTERED,
StateProvince varchar(50) NOT NULL)
CREATE TABLE lala.Country
(CountryID int IDENTITY(1,1) PRIMARY KEY CLUSTERED,
Country varchar(50) NOT NULL)
CREATE TABLE lala.AddressType
(AddressTypeID tinyint IDENTITY(1,1) PRIMARY KEY CLUSTERED,
AddressType varchar(20) NOT NULL)
CREATE TABLE lala.CustomerAddress
(CustomerAddressID int IDENTITY(1,1) PRIMARY KEY CLUSTERED,
AddressTypeID tinyint NOT NULL FOREIGN KEY (AddressTypeID) REFERENCES lala.AddressType(AddressTypeID),
PrimaryAddressFlag bit NOT NULL,
AddressLine1 varchar(30) NOT NULL,
AddressLine2 varchar(30) NULL,
AddressLine3 varchar(30) NULL,
City varchar(30) NOT NULL,
StateProvinceID int NULL FOREIGN KEY (StateProvinceID) REFERENCES lala.StateProvince(StateProvinceID),
PostalCode char(10) NULL,
CountryID int NULL FOREIGN KEY (CountryID) REFERENCES lala.Country(CountryID));
CREATE TABLE lala.Customer
(CustomerID		int	IDENTITY(1,1) PRIMARY KEY CLUSTERED,
CustomerName	varchar(50)	NOT NULL UNIQUE NONCLUSTERED,
CreditLine	smallmoney	NULL CHECK (CreditLine >= 0 AND CreditLine <= 50000),
OutstandingBalance smallmoney NULL DEFAULT 0,
AvailableCredit AS (CreditLine - OutstandingBalance),
CreationDate datetime NOT NULL DEFAULT getdate());
CREATE TABLE lala.CustomerToCustomerAddress
(CustomerID int NOT NULL FOREIGN KEY (CustomerID) REFERENCES lala.Customer(CustomerID),
CustomerAddressID int NOT NULL FOREIGN KEY (CustomerAddressID) REFERENCES lala.CustomerAddress(CustomerAddressID),
CONSTRAINT PK_CustomerToCustomerAddress PRIMARY KEY CLUSTERED(CustomerID, CustomerAddressID));


