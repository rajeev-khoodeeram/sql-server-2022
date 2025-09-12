--On Host A, back up Mirrortest
BACKUP DATABASE MirrorTest TO DISK = 'c:\backup\mirrorfull.bak'
BACKUP LOG MirrorTest TO DISK = 'c:\backup\mirrorlog.trn'
