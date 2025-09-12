-- Get the employee numbers for all employees who work for either project p1 or project p2 (or both):

use sample;

-- we can use distinct to avoid duplicates (ex -
select emp_no from dbo.works_on where project_no='p1' or project_no='p2';
