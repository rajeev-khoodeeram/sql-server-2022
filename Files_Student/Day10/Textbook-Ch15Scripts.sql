
--Example 15.1 
USE tempdb;
SELECT name, create_date FROM tempdb.sys.tables 
    WHERE name LIKE '#%';

--Example 15.2 
USE tempdb;
SELECT user_object_reserved_page_count AS user_pages,
internal_object_reserved_page_count AS internal_obj_pages,
version_store_reserved_page_count AS version_store_pages
    FROM tempdb.sys.dm_db_file_space_usage;

--Example 15.3
USE sample;
CREATE TABLE mytable
        (col1 VARCHAR(1000),
         col2 VARCHAR(3000),
         col3 VARCHAR(3000),
          col4 VARCHAR(3000));
    INSERT INTO mytable 
       SELECT REPLICATE('a', 1000), REPLICATE('b', 3000), 
               REPLICATE('c', 3000), REPLICATE('d', 3000);

--Example 15.4
USE sample;
SELECT  rows, type_desc AS page_type, total_pages AS pages
       FROM sys.partitions p JOIN sys.allocation_units a ON 
                        p.partition_id = a.container_id
       WHERE object_id = object_id('mytable');
Example 15.5
USE sample;
SELECT allocated_page_page_id AS page, index_id AS ind, 
                       page_type_desc AS description
     FROM sys.dm_db_database_page_allocations  (DB_ID('sample'), 
         OBJECT_ID('employee'),NULL, NULL, 'DETAILED')
     WHERE is_allocated = 1;

--Example 15.6
USE sample;
DECLARE @db_id  CHAR(10) = db_id('sample')
SELECT OBJECT_NAME(object_id) table_name, page_id
FROM sys.dm_db_page_info
(@db_id,1, 21320,  N'LIMITED');
Example 15.7
bcp AdventureWorks.Person.Address out "address.txt" –T –c
Example 15.8
sqlcmd –S NTB11901 –i C:\ms0510.sql –o C:\ms0510.rpt
Example 15.9
1>USE sample;
2>SELECT * FROM project
3>:EXIT(SELECT @@rowcount)
Example 15.10
mssql-cli -S LAPTOP-TVUM0CNL -U sa

