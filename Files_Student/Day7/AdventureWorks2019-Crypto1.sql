USE Adventureworks2016
GO
IF NOT EXISTS (SELECT * FROM sys.symmetric_keys WHERE symmetric_key_id=101)
CREATE MASTER KEY ENCRYPTION BY PASSWORD = 'secret'
GO
CREATE CERTIFICATE HRCert
WITH SUBJECT = 'Job Comments'
GO
CREATE SYMMETRIC KEY CommentKey
WITH ALGORITHM = DES
ENCRYPTION BY CERTIFICATE HRCert
GO
ALTER TABLE HumanResources.JobCandidate
ADD Comments varbinary(8000)
GO
OPEN SYMMETRIC KEY CommentKey
DECRYPTION BY CERTIFICATE HRCert
UPDATE HumanResources.JobCandidate
SET Comments = EncryptByKey(Key_GUID('CommentKey'), 'No Comments')
GO
SELECT JobCandidateID,ModifiedDate,Comments FROM HumanResources.JobCandidate
