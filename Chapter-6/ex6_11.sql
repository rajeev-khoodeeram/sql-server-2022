-- Get the names and budgets for all projects with a budget between $95,000 and $120,000, inclusive:

use sample;

-- select project_name, budget from project where budget >=95000 and budget <=120000;
-- OR
select project_name, budget from project where budget between 95000 and 120000;
