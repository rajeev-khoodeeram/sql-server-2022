-- 1️⃣ Create a SQL Server login
USE [master];
GO

CREATE LOGIN [project-update] 
    WITH PASSWORD = N'Secret555', 
    CHECK_POLICY = ON;
GO

-- 2️ Create a database user in your Project database
USE [Project];  
GO


CREATE USER [project-update] FOR LOGIN [project-update];
GO

-- 3️ Grant  permissions on HR.Employee table only
GRANT INSERT, DELETE, UPDATE ON HR.Employee TO [project-update]; 
GO

-- 4 Verify permissions
SELECT 
    princ.name AS UserName,
    perm.permission_name,
    perm.state_desc,
    obj.name AS ObjectName,
    obj.type_desc
FROM sys.database_principals princ
JOIN sys.database_permissions perm ON perm.grantee_principal_id = princ.principal_id
JOIN sys.objects obj ON obj.object_id = perm.major_id
WHERE princ.name = 'project-update';
GO

