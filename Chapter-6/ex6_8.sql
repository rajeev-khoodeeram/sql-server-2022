-- Get the employee numbers and last names of all employees who do not belong to the department d2:

use sample;

-- can also use NOT dept_no = 'd2'
select emp_no, emp_lname from dbo.employee where dept_no != 'd2';
