use AdventureWorks2016
go

DECLARE @temp1 TABLE (hiredate date, LoginID nvarchar(256), Gender nchar(1));

INSERT INTO @temp1 SELECT hiredate, LoginID, Gender FROM HumanResources.Employee;

select * from @temp1