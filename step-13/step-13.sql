-- @Author : Rajeev Khoodeeram, trios College, ON, Canada 
-- Make sure we are in the Project database
USE Project;
GO

-- Create non-clustered index on LastName
CREATE NONCLUSTERED INDEX IX_Employee_LastName
ON HR.Employee (LastName);
GO

-- Create non-clustered index on Office
CREATE NONCLUSTERED INDEX IX_Employee_Office
ON HR.Employee (OfficeNo);
GO
