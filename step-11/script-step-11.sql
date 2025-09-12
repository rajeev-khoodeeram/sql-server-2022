SELECT db.name AS Name, type_desc AS Type,Physical_Name AS Location
FROM sys.master_files mf
INNER JOIN sys.databases db 
ON db.database_id = mf.database_id

SELECT * FROM sys.sql_logins WHERE name = 'woot'

USE Project
GO
SELECT * FROM sys.sysusers WHERE hasdbaccess = 1
SELECT * FROM sys.database_role_members
SELECT * FROM sys.database_principals WHERE name = 'db_owner'

