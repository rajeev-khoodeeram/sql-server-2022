CREATE DATABASE Project
ON PRIMARY 
(
    NAME = Project_Data,
    FILENAME = 'C:\mis-2025\Data\Project_Data.mdf',  -- custom location for data
    SIZE = 10MB, 
    MAXSIZE = 200MB, 
    FILEGROWTH = 10MB
)
LOG ON
(
    NAME = Project_Log,
    FILENAME = 'C:\mis-2025\SQLLogs\Project_Log.ldf',  -- custom location for logs
    SIZE = 5MB, 
    MAXSIZE = 50MB, 
    FILEGROWTH = 5MB
);



SELECT name, physical_name AS FileLocation, type_desc
FROM sys.master_files
WHERE database_id = DB_ID('Project');
