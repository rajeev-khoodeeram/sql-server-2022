--Example 9.1
USE sample;
SELECT object_id, principal_id, type
     FROM sys.objects
    WHERE name = 'employee';
--Example 9.2
USE sample;
SELECT sys.objects.name
  FROM sys.objects INNER JOIN sys.columns
  ON sys.objects.object_id = sys.columns.object_id
   WHERE sys.objects.type = 'U'
   AND sys.columns.name = 'project_no';
--Example 9.3
SELECT sys.database_principals.name
FROM sys.database_principals INNER JOIN sys.objects
ON sys.database_principals.principal_id = sys.objects.schema_id
WHERE sys.objects.name = 'employee'
AND sys.objects.type = 'U';
--Example 9.4
USE sample;
SELECT   t.table_name
   FROM information_schema.tables t INNER JOIN
         information_schema.columns c
   ON t.table_name = c.table_name
   AND c.column_name = 'project_no';
--Example 9.5
USE sample;
EXEC sp_configure 'show advanced options' , 1;
RECONFIGURE WITH OVERRIDE;
EXEC sp_configure 'fill factor', 100;
RECONFIGURE WITH OVERRIDE;
--Example 9.6
USE sample;
SELECT object_id
   FROM sys.objects
   WHERE name = 'employee';
SELECT object_id('employee');
 
