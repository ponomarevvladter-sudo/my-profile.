
BACKUP DATABASE FilmotekaDB
TO DISK = N'C:\SQLBackups\FilmotekaDB_full.bak'
WITH INIT, FORMAT, NAME=N'Полная резервная копия FilmotekaDB',
     STATS=10, CHECKSUM;
GO

RESTORE VERIFYONLY
FROM DISK = N'C:\SQLBackups\FilmotekaDB_full.bak'
WITH CHECKSUM;
GO
