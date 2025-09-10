CREATE DATABASE test_db
ON 
PRIMARY
(
    NAME = test_db_dat,
    FILENAME = 'C:\mis-2025\test_db.mdf',
    SIZE = 5MB,
    MAXSIZE = UNLIMITED,
    FILEGROWTH = 8%
)
LOG ON
(
    NAME = test_db_log,
    FILENAME = 'C:\mis-2025\test_db_log.ldf',
    SIZE = 2MB,
    MAXSIZE = 10MB,
    FILEGROWTH = 500KB
);
