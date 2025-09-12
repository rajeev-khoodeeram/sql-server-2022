
--Example 20.1
USE master; 
SELECT spid, dbid, uid, cpu
FROM master.dbo.sysprocesses
order by cpu DESC;


--Example 20.2
SELECT session_id, database_id, user_id, cpu_time, sql_handle 
      FROM sys.dm_exec_requests
     order by cpu_time DESC


--Example 20.3
SELECT TOP 20 SUM(total_worker_time) AS cpu_total,
SUM(execution_count) AS exec_ct, COUNT(*) AS all_stmts, plan_handle
FROM sys.dm_exec_query_stats
GROUP BY plan_handle
ORDER BY cpu_total;


--Example 20.4
SELECT type, SUM(pages_kb)
FROM sys.dm_os_memory_clerks
WHERE pages_kb != 0
GROUP BY type
ORDER BY 2 DESC;


--Example 20.5
SELECT type , SUM(pages_in_bytes) AS total_memory
FROM sys.dm_os_memory_objects
GROUP BY type
ORDER BY total_memory DESC;


--Example 20.6
SELECT wait_type, waiting_tasks_count, wait_time_ms
FROM sys.dm_os_wait_stats
ORDER BY wait_type;


--Example 20.7
SELECT database_id, file_id, num_of_reads,
num_of_bytes_read, num_of_bytes_written
FROM sys.dm_io_virtual_file_stats (NULL, NULL);


--Example 20.8
SELECT net_transport, auth_scheme
FROM sys.dm_exec_connections
WHERE session_id=@@SPID;


--Example 20.9
SELECT num_reads, num_writes
FROM sys.dm_exec_connections;


--Example 20.10
USE sample;
CREATE TABLE orders
   (orderid INTEGER NOT NULL,
    orderdate DATE,
    shippeddate DATE,
    freight money);
CREATE TABLE order_details
   (productid INTEGER NOT NULL,
    orderid INTEGER NOT NULL,
    unitprice money,
    quantity INTEGER);


--Example 20.11
-- This batch inserts 3000 rows in the table orders
USE sample;
declare @i int, @order_id integer 
            declare @orderdate datetime
            declare @shipped_date datetime
            declare @freight money
            set @i = 1
            set @orderdate = getdate()
            set @shipped_date = getdate()
            set @freight = 100.00
           while @i < 3001
            begin
            insert into orders (orderid, orderdate, shippeddate, freight)
              values(@i, @orderdate, @shipped_date, @freight)
            set @i = @i+1
            end


--Example 20.12
-- This batch inserts 30000 rows in order_details and modifies some of them
USE sample
declare @i int, @j int
            set @i = 3000
            set @j = 10
            while @j > 0
            begin
            if @i > 0
                begin
                insert into order_details (productid, orderid, quantity) 
                       values (@i, @j, 5)
               set @i = @i – 1
               end
            else begin
                 set @j = @j – 1 
                 set @i = 3000
                end
            end
            go
            update order_details set quantity = 3
                   where productid in (1511, 2678)


--Example 20.13
USE sample;
SELECT orders.orderid, orders.shippeddate
         FROM orders
      WHERE orders.orderid between 806 and 1600
      and not exists (SELECT order_details.orderid
                                   FROM order_details 
                                   WHERE order_details.orderid = orders.orderid);

--Example 20.14
CREATE EVENT SESSION session1 ON SERVER
ADD EVENT sqlserver.sql_batch_starting(ACTION(package0.event_sequence,sqlserver.client_app_name,
sqlserver.client_pid,sqlserver.database_id,
sqlserver.database_name,sqlserver.nt_username,
sqlserver.query_hash,sqlserver.server_principal_name,sqlserver.session_id)
    WHERE ([package0].[equal_boolean]([sqlserver].[is_system],(0))))
ADD TARGET package0.event_file(SET filename=N'Session1.xel',max_file_size=(5),max_rollover_files=(4))
WITH (MAX_MEMORY=8192 KB,
EVENT_RETENTION_MODE=ALLOW_SINGLE_EVENT_LOSS,
      MAX_DISPATCH_LATENCY=5 SECONDS,MAX_EVENT_SIZE=0 KB,    
    MEMORY_PARTITION_MODE=PER_CPU,
TRACK_CAUSALITY=ON,STARTUP_STATE=OFF)


--Example 20.15
USE master;
ALTER EVENT SESSION Session1 ON SERVER STATE=start


--Example 20.16
USE master;
ALTER EVENT SESSION Session1 ON SERVER STATE=stop


--Example 20.17
USE master;
SELECT sessions.name AS SessionName, event1.package as PackageName,
     event1.name AS EventName,action1.name AS ActionName
     FROM sys.server_event_sessions sessions
     INNER JOIN sys.server_event_session_events event1
       ON sessions.event_session_id = event1.event_session_id
     INNER JOIN sys.server_event_session_actions action1
       ON sessions.event_session_id = action1.event_session_id
     WHERE sessions.name = 'session1' ;


--Example 20.18
USE master;
SELECT pkg.name as PackageName, obj.name as EventName
     FROM sys.dm_xe_packages pkg
     INNER JOIN sys.dm_xe_objects obj on pkg.guid = obj.package_guid
     WHERE obj.object_type = 'event'  AND pkg.name = 'filestream'
     ORDER by 2;


--Example 20.19
USE master;
ALTER DATABASE AdventureWorks SET QUERY_STORE=ON;


--Example 20.20
USE master;
GO
ALTER DATABASE AdventureWorks
SET QUERY_STORE ( OPERATION_MODE = READ_WRITE,
    CLEANUP_POLICY =  (STALE_QUERY_THRESHOLD_DAYS = 30),
    DATA_FLUSH_INTERVAL_SECONDS = 3000, MAX_STORAGE_SIZE_MB = 500,
    INTERVAL_LENGTH_MINUTES = 15, QUERY_CAPTURE_MODE = AUTO,
    MAX_PLANS_PER_QUERY = 1000);


--Example 20.21
USE AdventureWorks;
SELECT q.query_id, qt.query_text_id, qt.query_sql_text, 
    SUM(rs.count_executions) AS execution_count
FROM sys.query_store_query_text AS qt 
JOIN sys.query_store_query AS q  ON qt.query_text_id = q.query_text_id 
JOIN sys.query_store_plan AS p ON q.query_id = p.query_id 
JOIN sys.query_store_runtime_stats AS rs ON p.plan_id = rs.plan_id
GROUP BY q.query_id, qt.query_text_id, qt.query_sql_text
ORDER BY execution_count DESC;


--Example 20.22
USE AdventureWorks; 
SELECT TOP 10 rs.avg_duration, qt.query_sql_text, q.query_id,
    qt.query_text_id, p.plan_id, GETUTCDATE() AS curr_time, 
    rs.last_execution_time 
FROM sys.query_store_query_text AS qt 
JOIN sys.query_store_query AS q 
    ON qt.query_text_id = q.query_text_id 
JOIN sys.query_store_plan AS p 
    ON q.query_id = p.query_id 
JOIN sys.query_store_runtime_stats AS rs
    ON p.plan_id = rs.plan_id
WHERE rs.last_execution_time > DATEADD(HOUR, -1, GETUTCDATE())
ORDER BY rs.avg_duration DESC;


--Example 20.23
-- Copy Sales.OrderLines and Sales.Orders in the sample DB
USE sample;
SELECT * INTO salesorderLines
     FROM WideWorldImporters.Sales.OrderLines;
SELECT * INTO salesorders
     FROM WideWorldImporters.Sales.Orders;


--Example 20.24
USE master;
GO
-- Enable Query Store
ALTER DATABASE sample SET QUERY_STORE = ON;
GO
-- Configure Query Store
ALTER DATABASE sample SET QUERY_STORE 
  (OPERATION_MODE = READ_WRITE,
  DATA_FLUSH_INTERVAL_SECONDS = 600,
  MAX_STORAGE_SIZE_MB = 500,
  INTERVAL_LENGTH_MINUTES = 30);


--Example 20.25
-- Clear procedure cache
USE sample;
GO
-- Clear procedure cache
DBCC FREEPROCCACHE;
GO
-- Clear Query Store
ALTER DATABASE CURRENT SET QUERY_STORE CLEAR ALL;


--Example 20.26
EXEC sp_executesql  N'SELECT SUM(UnitPrice*Quantity)
     FROM SalesOrderLines sl
          JOIN salesorders so ON sl.OrderID=so.OrderID
     WHERE PackageTypeID = @typeID', N'@typeID int', @typeID = 7;
GO 600


--Example 20.27
USE sample;
DBCC FREEPROCCACHE; 
EXEC sp_executesql N'SELECT SUM(UnitPrice*Quantity)
FROM SalesOrderLines sl JOIN salesorders so ON sl.OrderID=SO.OrderID
   WHERE PackageTypeID = @typeID', N'@typeID INT', @typeID = 0;


--Example 20.28
EXEC sp_executesql N'SELECT SUM(UnitPrice*Quantity)
FROM SalesOrderLines sl JOIN salesorders so ON sl.OrderID=so.OrderID
     where PackageTypeID = @typeID', N'@typeID INT', @typeID = 7;
GO 20


--Example 20.29
USE sample;
SELECT reason, score,
    script=JSON_VALUE(details, '$.implementationDetails.script')
  FROM sys.dm_db_tuning_recommendations
  CROSS APPLY OPENJSON (Details, '$.planForceDetails')
    WITH ([query_id] int '$.queryId',
            regressedPlanId int '$.regressedPlanId',
            recommendedPlanId int '$.recommendedPlanId',
            regressedPlanErrorCount int,
            recommendedPlanErrorCount int,
            regressedPlanExecutionCount int,
            regressedPlanCpuTimeAverage float,
            recommendedPlanExecutionCount int,
            recommendedPlanCpuTimeAverage float
          ) AS planForceDetails;


--Example 20.30
USE master;
ALTER DATABASE sample
      SET AUTOMATIC_TUNING (FORCE_LAST_GOOD_PLAN = ON );


--Example 20.31
USE sample;
SELECT name, state
FROM sys.dm_db_tuning_recommendations
CROSS APPLY OPENJSON (Details, '$.planForceDetails')
    WITH ([query_id] int '$.queryId',
            regressedPlanId int '$.regressedPlanId',
            recommendedPlanId int '$.recommendedPlanId',
            regressedPlanErrorCount int,
            recommendedPlanErrorCount int,
            regressedPlanExecutionCount int,
            regressedPlanCpuTimeAverage float,
            recommendedPlanExecutionCount int,
            recommendedPlanCpuTimeAverage float
          ) AS planForceDetails;


--Example 20.32
USE sample;
SELECT name, actual_state, desired_state, reason
   FROM sys.database_automatic_tuning_options;

