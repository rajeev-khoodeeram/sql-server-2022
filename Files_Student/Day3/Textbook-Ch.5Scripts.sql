--Example 5.1
USE master;
CREATE DATABASE sample;
--Example 5.2
USE master;
CREATE DATABASE projects
  ON (NAME=projects_dat,
      FILENAME = 'C:\projects.mdf',
      SIZE = 10,
      MAXSIZE = 100,
      FILEGROWTH = 5)
LOG ON 
  (NAME=projects_log,
      FILENAME = 'C:\projects.ldf',
      SIZE = 40,
      MAXSIZE = 100,
      FILEGROWTH = 10);
--Example 5.3
USE master;
CREATE DATABASE AdventurWorks_snapshot
     ON (NAME = 'AdventureWorks_Data' ,
            FILENAME = 'C:\temp\snapshot_DB.mdf')
            AS SNAPSHOT OF AdventureWorks;
--Example 5.4
USE sample;
CREATE TABLE employee  (emp_no INTEGER NOT NULL,
                        emp_fname CHAR(20) NOT NULL,
                        emp_lname CHAR(20) NOT NULL,
                        dept_no CHAR(4) NULL);
CREATE TABLE department(dept_no CHAR(4) NOT NULL,
                        dept_name CHAR(25) NOT NULL,
                        location CHAR(30) NULL);
CREATE TABLE project   (project_no CHAR(4) NOT NULL,
                        project_name CHAR(15) NOT NULL,
                        budget FLOAT NULL);
CREATE TABLE works_on  (emp_no INTEGER NOT NULL,
                        project_no CHAR(4) NOT NULL,
                        job CHAR (15) NULL,
                        enter_date DATE NULL);
--Example 5.5
USE sample;
CREATE TABLE Item_Attributes  (
         item_id INT NOT NULL,
         attribute NVARCHAR(30) NOT NULL,
         value SQL_VARIANT NOT NULL,
         PRIMARY KEY (item_id, attribute) )
--Example 5.6
USE sample;
CREATE TABLE projects  (project_no CHAR(4)  DEFAULT 'p1',
                       project_name CHAR(15) NOT NULL,
                       budget FLOAT NULL
                       CONSTRAINT unique_no UNIQUE (project_no));
--Example 5.7
USE sample;
CREATE TABLE employee  (emp_no INTEGER NOT NULL,
                 emp_fname CHAR(20) NOT NULL,
                 emp_lname CHAR(20) NOT NULL,
                 dept_no CHAR(4) NULL,
                CONSTRAINT prim_empl PRIMARY KEY (emp_no));
--Example 5.8
USE sample;
CREATE TABLE employee
      (emp_no INTEGER NOT NULL CONSTRAINT prim_empl PRIMARY KEY,
       emp_fname CHAR(20) NOT NULL,
       emp_lname CHAR(20) NOT NULL,
       dept_no CHAR(4) NULL);
--Example 5.9
USE sample;
CREATE TABLE customer
     (cust_no INTEGER NOT NULL,
     cust_group CHAR(3) NULL,
     CHECK (cust_group IN ('c1', 'c2', 'c10')));
--Example 5.10
USE sample;
CREATE TABLE works_on  (emp_no INTEGER NOT NULL,
            project_no CHAR(4) NOT NULL,
               job CHAR (15) NULL,
              enter_date DATE NULL,
              CONSTRAINT prim_works PRIMARY KEY(emp_no, project_no),
              CONSTRAINT foreign_works FOREIGN KEY(emp_no)
                     REFERENCES employee (emp_no));
--Example 5.11
USE sample;
CREATE TABLE department(dept_no CHAR(4) NOT NULL,
                        dept_name CHAR(25) NOT NULL,
                        location CHAR(30) NULL,
                       CONSTRAINT prim_dept PRIMARY KEY (dept_no));
CREATE TABLE employee  (emp_no INTEGER NOT NULL, 
            emp_fname CHAR(20) NOT NULL,
            emp_lname CHAR(20) NOT NULL,
           dept_no CHAR(4) NULL,
           CONSTRAINT prim_emp PRIMARY KEY (emp_no),
           CONSTRAINT foreign_emp FOREIGN KEY(dept_no) REFERENCES department(dept_no));
CREATE TABLE project   (project_no CHAR(4) NOT NULL,
           project_name CHAR(15) NOT NULL,
           budget FLOAT NULL,
          CONSTRAINT prim_proj PRIMARY KEY (project_no));
CREATE TABLE works_on  (emp_no INTEGER NOT NULL,
  project_no CHAR(4) NOT NULL,
  job CHAR (15) NULL,
  enter_date DATE NULL,
  CONSTRAINT prim_works PRIMARY KEY(emp_no, project_no),
  CONSTRAINT foreign1_works FOREIGN KEY(emp_no) REFERENCES employee(emp_no),
  CONSTRAINT foreign2_works FOREIGN KEY(project_no) REFERENCES project(project_no));
--Example 5.12
USE sample;
CREATE TABLE works_on1
(emp_no INTEGER NOT NULL,
  project_no CHAR(4) NOT NULL,
  job CHAR (15) NULL,
  enter_date DATE NULL,
  CONSTRAINT prim_works1 PRIMARY KEY(emp_no, project_no),
  CONSTRAINT foreign1_works1 FOREIGN KEY(emp_no) 
       REFERENCES employee(emp_no) ON DELETE CASCADE, 
  CONSTRAINT foreign2_works1 FOREIGN KEY(project_no) 
       REFERENCES project(project_no) ON UPDATE CASCADE);
--Example 5.13
USE sample;
CREATE SYNONYM  prod 
               FOR AdventureWorks.Production.Product;
--Example 5.14
USE sample;
CREATE TYPE zip
   FROM SMALLINT NOT NULL;
--Example 5.15
USE sample;
CREATE TABLE customer
    (cust_no INT NOT NULL,
    cust_name CHAR(20) NOT NULL,
    city CHAR(20),
    zip_code ZIP,
   CHECK (zip_code BETWEEN 601 AND 99950))
--Example 5.16
USE sample;
CREATE TYPE person_table_t AS TABLE 
    ( name VARCHAR(30), salary DECIMAL(8,2));
--Example 5.17
USE master;
GO
ALTER DATABASE projects
ADD FILE (NAME=projects_dat1,
      FILENAME = 'C:\projects1.mdf',   SIZE = 10,
      MAXSIZE = 100,   FILEGROWTH = 5);
--Example 5.18
USE master;
ALTER DATABASE sample
ADD FILEGROUP Employee_FSGroup CONTAINS FILESTREAM;
GO
ALTER DATABASE sample
ADD FILE (NAME= employee_FS,
FILENAME = 'C:\DUSAN\emp_FS')
TO FILEGROUP Employee_FSGroup
--Example 5.19
USE sample;
CREATE TABLE employee_info
(id UNIQUEIDENTIFIER ROWGUIDCOL NOT NULL UNIQUE,
filestream_data VARBINARY(MAX) FILESTREAM NULL)
Example 5.20
USE master;
EXEC sp_configure 'show advanced options' , 1;
RECONFIGURE WITH OVERRIDE;
EXEC sp_configure 'contained database authentication' , 1;
RECONFIGURE WITH OVERRIDE;
ALTER DATABASE my_sample SET CONTAINMENT = PARTIAL;
EXEC sp_configure 'show advanced options' , 0;
RECONFIGURE WITH OVERRIDE;
--Example 5.21
USE sample;
ALTER TABLE employee
     ADD telephone_no CHAR(12) NULL;
--Example 5.22
USE sample;
ALTER TABLE employee
     DROP COLUMN telephone_no;
--Example 5.23
USE sample;
ALTER TABLE department
     ALTER COLUMN location CHAR(25) NOT NULL;
--Example 5.24
USE sample;
CREATE TABLE sales
     (order_no INTEGER NOT NULL,
     order_date DATE NOT NULL,
     ship_date DATE NOT NULL);
GO
ALTER TABLE sales
     ADD CONSTRAINT order_check CHECK(order_date <= ship_date);
--Example 5.25
USE sample;
ALTER TABLE sales
     ADD CONSTRAINT primaryk_sales PRIMARY KEY(order_no)
--Example 5.26
USE sample;
ALTER TABLE sales
DROP CONSTRAINT order_check;
--Example 5.27
USE sample;
ALTER TABLE sales
      NOCHECK CONSTRAINT ALL;
--Example 5.28
USE sample;
EXEC sp_rename @objname = department, @newname = subdivision
--Example 5.29
USE sample;
EXEC sp_rename @objname = 'sales.order_no' , @newname = ordernumber
