ALTER DATABASE test_db
ADD LOG FILE
(
    NAME = emp_log,
    FILENAME = 'C:\mis-2025\emp_log.ldf',
    SIZE = 2MB,
    MAXSIZE = UNLIMITED,
    FILEGROWTH = 2MB
);

