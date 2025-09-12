-- Get the first and last names and the corresponding employee number for every employee whose employee number equals 29346, 28559, or 25348

use sample;

select emp_no, emp_fname, emp_lname from employee  where emp_no in (29346,28559,25348);
