
--Example 13.1 
USE sample;
BEGIN TRANSACTION /* The beginning of the transaction */
UPDATE employee
    SET emp_no = 39831
    WHERE emp_no = 10102
    IF (@@error <> 0)
        ROLLBACK /* Rollback of the transaction */
UPDATE works_on
    SET emp_no = 39831
    WHERE emp_no = 10102
    IF (@@error <> 0)
        ROLLBACK
COMMIT /*The end of the transaction */

--Example 13.2
BEGIN TRANSACTION;
INSERT INTO department (dept_no, dept_name)
       VALUES ('d4', 'Sales');
SAVE TRANSACTION a;
INSERT INTO department (dept_no, dept_name)
       VALUES ('d5', 'Research');
SAVE TRANSACTION b; 
INSERT INTO department (dept_no, dept_name)
     VALUES ('d6', 'Management');
ROLLBACK TRANSACTION b;
INSERT INTO department (dept_no, dept_name)
   VALUES ('d7', 'Support');
ROLLBACK TRANSACTION a;
COMMIT TRANSACTION;

--Example 13.3
SELECT transaction_id ID, name, transaction_begin_time start,  transaction_type type
       FROM sys.dm_tran_active_transactions;

--Example 13.4
USE AdventureWorks;
SELECT DB_NAME(database_id) AS DBName,
   ROUND(CONVERT(FLOAT,total_log_size_in_bytes/1024)/1024,2)
 AS LogSize_in_MB,
   ROUND(CONVERT(FLOAT,used_log_space_in_bytes/1024)/1024,2) 
 	 AS LogUsedSize_in_MB,
   ROUND(used_log_space_in_percent,2) AS LogUsed_Percent
FROM sys.dm_db_log_space_usage;

--Example 13.5
SELECT name AS 'DBName', log_backup_time AS 'Last log backup time' 
      FROM sys.databases AS s
      CROSS APPLY sys.dm_db_log_stats(s.database_id);

--Example 13.6
USE sample;
ALTER TABLE employee SET (LOCK_ESCALATION = DISABLE);

--Example 13.7
USE AdventureWorks;
SELECT resource_type, DB_NAME(resource_database_id) as db_name,
   request_session_id, request_mode, request_status  
   FROM sys.dm_tran_locks
 WHERE request_status = 'WAIT;'

--Example 13.8
USE sample;
BEGIN TRANSACTION
UPDATE works_on
   SET job = 'Manager'
   WHERE emp_no = 18316
   AND project_no = 'p2'
WAITFOR DELAY '00:00:10'
UPDATE employee
   SET emp_lname = 'Green'
   WHERE emp_no = 9031
COMMIT
BEGIN TRANSACTION
UPDATE employee
     SET dept_no = 'd2'
   WHERE emp_no = 9031
WAITFOR DELAY '00:00:10'
DELETE FROM works_on
  WHERE emp_no = 18316
  AND project_no = 'p2'
COMMIT
