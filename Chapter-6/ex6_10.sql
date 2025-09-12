-- Get all columns for every employee whose employee number is neither 10102 nor 9031:

use sample;

select * from employee where emp_no NOT IN (10102,9031);
