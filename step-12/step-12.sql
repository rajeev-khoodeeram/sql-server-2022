-- @Author : Rajeev Khoodeeram
-- -- Switch to the Project database
USE Project;
GO

-- Create a new schema called HR
IF NOT EXISTS (SELECT * FROM sys.schemas WHERE name = 'HR')
BEGIN
    EXEC('CREATE SCHEMA HR');
END
GO

-- Create the Employee table in the HR schema
CREATE TABLE HR.Employee (
    EmployeeID INT IDENTITY(1,1) PRIMARY KEY,
    LastName VARCHAR(50) NOT NULL,
    FirstName varchar(50) NOT NULL,
    Title VARCHAR(30) NOT NULL,
    DeptName VARCHAR(20) NOT NULL,
    OfficeNo INT NOT NULL,
    Ext INT NOT NULL,
    HireDate DATE NOT NULL,
    Salary DECIMAL(18,2));
GO

