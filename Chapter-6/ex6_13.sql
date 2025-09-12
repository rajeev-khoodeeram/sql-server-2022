-- Get the names of all projects with a budget less than $100,000 and greater than $150,000:

use sample;

select project_name from project where budget NOT BETWEEN 100000 and 150000;
