-------------------------------------
-- Create a new database
-------------------------------------

CREATE DATABASE XMLTest
GO

USE XMLTest
GO

-------------------------------------
-- Create an XML Schema Collection
-------------------------------------

declare @schema XML
SELECT @schema = c FROM OPENROWSET (
   BULK 'c:\source\logRecordSchema.xsd', SINGLE_BLOB) AS TEMP(c)
CREATE XML SCHEMA COLLECTION LogRecordSchema AS @schema
GO

-------------------------------------
-- Create a new table
-------------------------------------

CREATE TABLE UniversalLog
(
	ID INT NOT NULL,
	LogDateTime DATETIME NOT NULL CONSTRAINT [DF_UniversalLog_LogDateTime]  DEFAULT (getdate()),
	ApplicationName NVARCHAR(50) NOT NULL,
	LogRecord XML(LogRecordSchema) NULL
)

-------------------------------------
-- Insert some records into the table
-------------------------------------

INSERT UniversalLog(ID, ApplicationName, LogRecord)
VALUES (1, 'SalesApp',
	'<logRecord machine="server1" timestamp="2000-01-12T12:13:14Z">
	<post eventType="appStart">
		<moreInformation>All Services starting</moreInformation>
	</post>
</logRecord>')

INSERT UniversalLog(ID, ApplicationName, LogRecord)
VALUES (2, 'Inventory',
	'<logRecord machine="server2" timestamp="2000-01-13T12:13:14Z">
	<post eventType="appStart"/>
	<information flag="warning">
		<message>Duplicate IP address</message>
	</information>
</logRecord>')

INSERT UniversalLog(ID, ApplicationName, LogRecord)
VALUES (3, 'HR',
	'<logRecord machine="server1" timestamp="2000-01-14T12:13:14Z">
	<error number="1001">
		<message>The user does not have enough permissions to execute query</message>
		<module>DataAccessLayer</module>
	</error>
</logRecord>')

INSERT UniversalLog(ID, ApplicationName, LogRecord)
VALUES (4, 'CustomerService',
	'<logRecord machine="server2" timestamp="2000-01-15T12:13:14Z">
	<post eventType="logOut"/>
	<information flag="custom">
		<message>User must change password on next login</message>
	</information>
</logRecord>')

INSERT UniversalLog(ID, ApplicationName, LogRecord)
VALUES (5, 'HoursReport',
	'<logRecord machine="server2" timestamp="2000-01-11T12:13:14Z">
	<information flag="failure">
		<message>Hard Disk with ID #87230283 is not responding</message>
	</information>
	<error number="18763">
		<message>Application can not start</message>
		<module>AppLoader</module>
	</error>
	<post eventType="appStart"/>
</logRecord>')


-------------------------------------
-- Show me the records in the table
-------------------------------------

SELECT * FROM UniversalLog
GO