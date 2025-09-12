USE AdventureWorks2016
GO
OPEN SYMMETRIC KEY CommentKey
DECRYPTION BY CERTIFICATE HRCert;
SELECT JobCandidateID,ModifiedDate,
CONVERT(varchar, DecryptByKey(Comments))
AS "Decrypted Comments"
FROM HumanResources.JobCandidate