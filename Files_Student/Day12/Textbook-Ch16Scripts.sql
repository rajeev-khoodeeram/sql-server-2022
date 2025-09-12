--Example 16.1
USE master; 
BACKUP DATABASE sample
   TO DISK = 'C:\sample.bak'
   WITH INIT, COMPRESSION;

--Example 16.2
USE master;
SELECT databasepropertyex('sample', 'recovery');

--Example 16.3
USE master;
SELECT name, database_id, recovery_model_desc AS model
               FROM sys.databases
              WHERE name = 'sample';

