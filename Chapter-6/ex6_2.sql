-- This file has been created by Rajeev khoodeeram
-- Get the names and numbers of all departments located in Dallas

USE sample;

select dept_name, dept_no
	FROM department
	WHERE location = 'Dallas';
