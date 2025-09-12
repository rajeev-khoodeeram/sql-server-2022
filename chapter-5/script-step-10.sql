USE Project;
GO

-- Create a database user mapped to the existing login
CREATE USER woot FOR LOGIN woot;
GO

-- Grant full control (db_owner role) to the user
ALTER ROLE db_owner ADD MEMBER woot;
GO

