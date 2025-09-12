--On Host B, restore Mirrortest backup with NORECOVERY!
RESTORE DATABASE MirrorTest FROM DISK = 'C:\backup\mirrorfull.bak' WITH NORECOVERY, MOVE 'MirrorTest' TO 'c:\backup\MirrorTest2.mdf', MOVE 'MirrorTest_log' TO 'c:\backup\MirrorTest2.log';
GO
RESTORE DATABASE MirrorTest FROM DISK = 'C:\backup\mirrorlog.trn' WITH NORECOVERY
GO