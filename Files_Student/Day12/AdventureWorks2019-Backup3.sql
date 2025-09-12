--Good form to back up log once more to catch the last few transactions
BACKUP LOG AdventureWorks2016 TO DISK = 'D:\backup\awlastlog.trn' WITH NORECOVERY
GO

--Restore everything (Close all other tabs first!)
USE master
GO
RESTORE DATABASE AdventureWorks2016 FROM DISK = 'D:\backup\aw.bak' WITH NORECOVERY
RESTORE DATABASE AdventureWorks2016 FROM DISK = 'D:\backup\awdiff.bak' WITH NORECOVERY
RESTORE DATABASE AdventureWorks2016 FROM DISK = 'D:\backup\awlastlog.trn' WITH RECOVERY
