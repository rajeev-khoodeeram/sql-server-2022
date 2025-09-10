ALTER DATABASE test_db
MODIFY FILE
(
    NAME = test_db_dat,
    SIZE = 10MB
);



SELECT 
    name AS LogicalName,
    physical_name AS FileLocation,
    type_desc AS FileType,
    size * 8 / 1024 AS SizeMB,      -- size is in 8KB pages, so convert to MB
    max_size,
    growth
FROM sys.master_files
WHERE database_id = DB_ID('test_db');

