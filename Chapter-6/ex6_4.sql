-- Get the project names for all projects with a budget > 60000 £. The current rate of exchange is 0.51 £ per $1

use sample;

select project_name from dbo.project where (0.51 * budget) > 60000

