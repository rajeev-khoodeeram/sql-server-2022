USE msdb;
GO

-- 1. Create the job
EXEC sp_add_job
    @job_name = N'MaintenancePlan_RebuildIndexes',
    @enabled = 1,
    @description = N'Rebuild indexes and update statistics every Sunday at 5AM',
    @owner_login_name =N'woot';
GO

-- 2. Add a job step to rebuild indexes and update statistics
EXEC sp_add_jobstep
    @job_name = N'MaintenancePlan_RebuildIndexes',
    @step_name = N'RebuildIndexes_UpdateStats',
    @subsystem = N'TSQL',
    @command = N'
        USE project;  -- replace with your DB
        ALTER INDEX ALL ON dbo.employee REBUILD;  -- replace with your table
        UPDATE STATISTICS dbo.employee WITH FULLSCAN;
    ',
    @on_success_action = 1,
    @on_fail_action = 2;
GO

-- 3. Create a schedule (Sunday 5:00 AM)
EXEC sp_add_schedule
    @schedule_name = N'Sunday_5AM',
    @freq_type = 8,          -- weekly
    @freq_interval = 1,      -- Sunday
    @freq_subday_type = 1,   -- once
    @freq_recurrence_factor = 1,
    @active_start_time = 050000; -- 5:00 AM
GO

-- 4. Attach schedule to the job
EXEC sp_attach_schedule
    @job_name = N'MaintenancePlan_RebuildIndexes',
    @schedule_name = N'Sunday_5AM';
GO

-- 5. Add the job to the server
EXEC sp_add_jobserver
    @job_name = N'MaintenancePlan_RebuildIndexes',
    @server_name = N'(LOCAL)';
GO

-- 6. Setup email notifications on failure (Database Mail operator must exist)
EXEC msdb.dbo.sp_update_job
    @job_name = N'MaintenancePlan_RebuildIndexes',
    @notify_level_email = 2,  -- 1=Success, 2=Failure, 3=Both
    @notify_email_operator_name = N'woot';
GO

