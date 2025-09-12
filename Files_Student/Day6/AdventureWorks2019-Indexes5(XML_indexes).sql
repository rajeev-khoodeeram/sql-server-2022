USE XMLTest
GO

ALTER TABLE dbo.UniversalLog
ADD CONSTRAINT ULogPK PRIMARY KEY CLUSTERED (ID)

CREATE PRIMARY XML INDEX LogRecordPrimaryIdx
ON UniversalLog (LogRecord);


CREATE XML INDEX LogRecordSecondaryIdxPath
ON UniversalLog (LogRecord)
USING XML INDEX LogRecordPrimaryIdx
FOR PATH;


CREATE XML INDEX LogRecordSecondaryIdxValue
ON UniversalLog (LogRecord)
USING XML INDEX LogRecordPrimaryIdx
FOR VALUE;


CREATE XML INDEX LogRecordSecondaryIdxProperty
ON UniversalLog (LogRecord)
USING XML INDEX LogRecordPrimaryIdx
FOR PROPERTY;
