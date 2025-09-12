EXEC sp_configure 'show advanced options', 1;
RECONFIGURE;
EXEC sp_configure 'Database Mail XPs', 1;
RECONFIGURE;



EXEC msdb.dbo.sysmail_add_account_sp
    @account_name = 'RajeevFakeMailAccount',
    @description = 'Fake account for testing purposes only - MIS course - 2025',
    @email_address = 'rajeevfakeuser@example.com',
    @display_name = 'Fake User Rajeev',
    @mailserver_name = 'smtp.fake-server.com'; -- Fake server


EXEC msdb.dbo.sysmail_add_profile_sp
    @profile_name = 'RajeevFakeMailProfile',
    @description = 'Fake profile for testing notifications';


EXEC msdb.dbo.sysmail_add_profileaccount_sp
    @profile_name = 'RajeevFakeMailProfile',
    @account_name = 'RajeevFakeMailAccount',
    @sequence_number = 1;


EXEC msdb.dbo.sysmail_add_principalprofile_sp
    @profile_name = 'RajeevFakeMailProfile',
    @principal_id = 0,  -- 0 = Public role
    @is_default = 1;    -- Make it the default
