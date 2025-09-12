--****************************************************************************************
--****************************************************************************************
--******************CLOSE ALL OTHER TABS IN SSMS FIRST!!!!!!!!!***************************
--****************************************************************************************
--****************************************************************************************

--Back up transactions since last full backup AS WELL AS the transactions written by clients
--until the last backup is restored (WITH NORECOVERY) so we never miss even a single transaction!
BACKUP LOG AwesomeDatabase TO DISK = 'Z:\backups2\awesomedatabaseLASTLOGbackup.trn' WITH NORECOVERY
GO

--Restore last full backup followed by the log backup from above
USE master
GO
RESTORE DATABASE AwesomeDatabase FROM DISK = 'Z:\backups2\awesomedatabaseFULLbackup.bak' WITH NORECOVERY
RESTORE DATABASE AwesomeDatabase FROM DISK = 'Z:\backups2\awesomedatabaseLASTLOGbackup.trn' WITH RECOVERY
