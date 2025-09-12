
--Example 21.1
CREATE DATABASE sample2 
ON PRIMARY
(NAME = sample2_data,
  FILENAME = 'C:\temp\sample2_data.mdf', size=500MB),
  FILEGROUP sample2_fg CONTAINS MEMORY_OPTIMIZED_DATA
(NAME = sample2_dir,
  FILENAME = 'C:\temp\sample2_dir')
LOG ON
(NAME = sample2_log,
  FILENAME='C:\temp\sample2_log.ldf', size=500MB);


--Example 21.2
ALTER DATABASE sample
ADD FILEGROUP sample_fg CONTAINS MEMORY_OPTIMIZED_DATA;
GO
ALTER DATABASE sample
ADD FILE (NAME = sample_dir, FILENAME = 'C:\temp\sample_file')
   TO FILEGROUP sample_fg;


--Example 21.3
USE sample2;
CREATE TABLE employee_mem
( emp_no int not null, emp_lname CHAR(20) NOT NULL ,
  emp_fname CHAR(20) NOT NULL, dept_no CHAR(4) NOT NULL,
  PRIMARY KEY NONCLUSTERED HASH (emp_no)  
    WITH (BUCKET_COUNT = 1000))   
    WITH (MEMORY_OPTIMIZED = ON, DURABILITY = SCHEMA_AND_DATA);


--Example 21.4
CREATE TABLE employee_mem2
( emp_no int not null, emp_lname CHAR(20) NOT NULL ,
  emp_fname CHAR(20) NOT NULL, dept_no CHAR(4) NOT NULL,
  PRIMARY KEY NONCLUSTERED  (emp_no)  )   
    WITH (MEMORY_OPTIMIZED = ON, DURABILITY = SCHEMA_AND_DATA);


--Example 21.5
USE sample2;
CREATE TABLE employee_mem4
(emp_no int not null PRIMARY KEY NONCLUSTERED HASH WITH (BUCKET_COUNT=1000),
 emp_lname CHAR(20) NOT NULL ,
  emp_fname CHAR(20) NOT NULL, dept_no CHAR(4) NOT NULL,
  INDEX i_lname NONCLUSTERED  (emp_lname))
    WITH (MEMORY_OPTIMIZED = ON, DURABILITY = SCHEMA_AND_DATA);


--Example 21.6
USE sample2;
CREATE TABLE project_mem (project_no INT NOT NULl PRIMARY KEY
  NONCLUSTERED HASH WITH (BUCKET_COUNT = 1024),
 	project_name  CHAR (20), budget DEC(8,2))
 WITH (MEMORY_OPTIMIZED = ON, DURABILITY = SCHEMA_AND_DATA);


--Example 21.7 
USE sample2;
GO
CREATE PROCEDURE dbo.increase_budget_mem (@percent INT=10)
WITH NATIVE_COMPILATION, SCHEMABINDING, EXECUTE AS OWNER
AS  BEGIN ATOMIC WITH 
   (TRANSACTION ISOLATION LEVEL = SNAPSHOT,LANGUAGE = N'us_english')
     UPDATE dbo.project_mem 
                     SET budget = budget + budget * @percent/100
 END


--Example 21.8
SELECT OBJECTPROPERTY(OBJECT_ID('sample2.dbo.employee_mem'),
                     'TableIsMemoryOptimized'); 


--Example 21.9
SELECT object_id ,is_memory_optimized, durability, durability_desc
  FROM sys.tables WHERE name = 'employee_mem';


--Example 21.10
--Displaying space usage for a DB with at least one MEMORY_OPTIMIZED file group
sp_spaceused -- @objname ='employee_mem',
             @updateusage = 'FALSE',
		     @mode = 'ALL',
		     @oneresultset = '1',
		     @include_total_xtp_storage = '1'

--Example 21.11
SELECT OBJECT_NAME(object_id) table_name,
        memory_allocated_for_table_kb, memory_allocated_for_indexes_kb 
FROM sys.dm_db_xtp_table_memory_stats;


--Example 21.12
CREATE RESOURCE POOL Pool_mem WITH (MAX_MEMORY_PERCENT=50); 
ALTER RESOURCE GOVERNOR RECONFIGURE; 

--Example 21.13
EXEC sp_xtp_bind_db_resource_pool  'sample2', 'Pool_mem';



