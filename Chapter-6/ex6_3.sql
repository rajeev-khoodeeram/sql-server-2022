-- @Author : Dr Rajeev Khoodeeram
-- Get the last and first names of all employees with employee numbers greater than or equal to 15000:

select emp_fname, emp_lname
	from employee
	where emp_no > 15000;
