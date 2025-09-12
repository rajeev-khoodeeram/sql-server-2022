--Example 11.1
USE sample;
GO
CREATE VIEW v_clerk
   AS SELECT emp_no, project_no, enter_date
       FROM works_on
      WHERE job = 'Clerk';
--Example 11.2
USE sample;
GO
CREATE VIEW v_without_budget
   AS SELECT project_no, project_name
             FROM project;
--Example 11.3
USE sample;
GO
CREATE VIEW v_count(project_no, count_project)
   AS SELECT project_no, COUNT(*)
             FROM works_on
            GROUP BY project_no;
--Example 11.4
USE sample;
GO
CREATE VIEW v_count1
   AS SELECT project_no, COUNT(*) count_project
           FROM works_on
         GROUP BY project_no;
--Example 11.5
USE sample;
GO
CREATE VIEW v_project_p2
  AS SELECT emp_no
           FROM v_clerk
         WHERE project_no ='p2';
--Example 11.6
USE sample;
GO
ALTER VIEW v_without_budget
   AS SELECT project_no, project_name
            FROM project
          WHERE project_no >= 'p3';
--Example 11.7
USE sample;
GO
DROP VIEW v_count;
--Example 11.8
USE sample;
GO
DROP VIEW v_clerk;
--Example 11.9
USE sample;
GO
CREATE VIEW v_d2
  AS SELECT emp_no, emp_lname
          FROM employee
         WHERE dept_no ='d2';
GO
SELECT emp_lname
     FROM v_d2
     WHERE emp_lname LIKE 'J%';
--Example 11.10
USE sample;
GO
CREATE VIEW v_dept
   AS SELECT dept_no, dept_name
           FROM department;
GO
INSERT INTO v_dept
     VALUES('d4', 'Development');
--Example 11.11
USE sample;
GO
CREATE VIEW v_2006_check
   AS SELECT emp_no, project_no, enter_date
           FROM works_on
          WHERE enter_date BETWEEN '01.01.2006' AND '12.31.2006'
          WITH CHECK OPTION;
GO
INSERT INTO v_2006_check
     VALUES (22334, 'p2', '1.15.2007');
--Example 11.12
USE sample;
GO
CREATE VIEW v_2006_nocheck
   AS SELECT emp_no, project_no, enter_date
            FROM works_on
           WHERE enter_date BETWEEN '01.01.2006' AND '12.31.2006';
GO
INSERT INTO v_2006_nocheck
    VALUES (22334, 'p2', '1.15.2007');
SELECT * 
    FROM v_2006_nocheck;
--Example 11.13
USE sample;
GO
CREATE VIEW v_sum(sum_of_budget)
   AS SELECT SUM(budget)
           FROM project;
GO
SELECT *
   FROM v_sum;
--Example 11.14
USE sample;
GO
CREATE VIEW v_p1
  AS SELECT emp_no, job
          FROM works_on
        WHERE project_no = 'p1';
GO
UPDATE v_p1
     SET job = NULL
    WHERE job = 'Manager';
--Example 11.15
USE sample;
GO
CREATE VIEW v_100000
   AS SELECT project_no, budget
           FROM project
         WHERE budget > 100000
         WITH CHECK OPTION;
GO
UPDATE v_100000
   SET budget = 93000
   WHERE project_no = 'p3';
--Example 11.16
USE sample;
GO
CREATE VIEW v_uk_pound (project_number, budget_in_pounds)
   AS SELECT project_no, budget*0.65
            FROM project
          WHERE budget > 100000;
GO
SELECT * 
     FROM v_uk_pound;
--Example 11.17
USE sample;
GO
CREATE VIEW v_project_p1
   AS SELECT emp_no, job
            FROM works_on
           WHERE project_no = 'p1';
GO
DELETE FROM v_project_p1
   WHERE job = 'Clerk';
--Example 11.18
USE sample;
GO
CREATE VIEW v_budget (budget_reduction)
   AS SELECT budget*0.9
             FROM project; 
GO
DELETE FROM v_budget;
