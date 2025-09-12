USE Adventureworks2016
GO
SELECT index_id, avg_fragmentation_in_percent, avg_page_space_used_in_percent
FROM sys.dm_db_index_physical_stats (DB_ID('AdventureWorks2016'), OBJECT_ID('HumanResources.Employee'), NULL, NULL, 'DETAILED')
WHERE index_id <> 0;
GO

ALTER INDEX ALL ON lala.Customer
REBUILD WITH (FILLFACTOR = 90, ONLINE = ON);
GO

ALTER INDEX ALL ON lala.Customer
REORGANIZE;
GO
