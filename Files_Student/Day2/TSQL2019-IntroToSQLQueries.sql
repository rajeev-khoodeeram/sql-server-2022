---------------------------------------------------------------------
-- SAMPLE QUERIES
---------------------------------------------------------------------
-- Some examples of syntax 
-- OOBLA is a column alias for returned results, results can be ORDERed prior to display by a unique column

USE TSQL2016;

SELECT * 
FROM HR.Employees;

SELECT empid, lastname
FROM HR.Employees;

SELECT empid, lastname
FROM HR.Employees
ORDER BY lastname;

SELECT empid, lastname as OOBLA
FROM HR.Employees
ORDER BY 1;

SELECT empid, firstname + ' ' + lastname
FROM HR.Employees;

SELECT empid, firstname + ' ' + lastname AS fullname
FROM HR.Employees;



---------------------------------------------------------------------
-- Using T-SQL in a Relational Way 
---------------------------------------------------------------------
-- With DISTINCT, unique combinations are returned only!)
-- YEAR(date) is a cast/conversion of a column that is formatted as a date data type

SELECT country
FROM HR.Employees;

SELECT DISTINCT country
FROM HR.Employees;

SELECT custid, YEAR(orderdate)
FROM Sales.Orders
ORDER BY 1, 2;

SELECT custid, YEAR(orderdate) as LALA
FROM Sales.Orders
ORDER BY 1, 2;

SELECT DISTINCT custid, YEAR(orderdate) AS orderyear
FROM Sales.Orders;



---------------------------------------------------------------------
-- Let's play with grouping/summarizing records during a query!!!
---------------------------------------------------------------------

SELECT *
FROM Sales.Orders;

-- This fails because it doesn't return a single result for orderid that can be paired with each custid

SELECT custid, orderid
FROM Sales.Orders
GROUP BY custid;

-- This works, because the MAXimum orderid is SELECTED from each group and paired next to each unique custid
-- MAX is an aggregate function

SELECT custid, MAX(orderid) as HighestOrderID
FROM Sales.Orders
GROUP BY custid;

-- This doesn't return anything because the WHERE clause is executed on each record/row individually (not as a group).

SELECT shipperid, SUM(freight) AS totalfreight
FROM Sales.Orders
WHERE freight > 20000.00
GROUP BY shipperid;

-- The GROUP BY clause groups records together for processing by shipperid (the HAVING clause narrows down the results with the SUM aggregate function):

SELECT shipperid, SUM(freight) AS totalfreight
FROM Sales.Orders
GROUP BY shipperid
HAVING SUM(freight) > 20000.00;



---------------------------------------------------------------------
-- Logical Query Processing Phases:
-- FROM > WHERE > GROUP BY > HAVING > SELECT > ORDER BY
---------------------------------------------------------------------

-- fails (WHERE is executed before SELECT, so it doesn't know what yearhired is!)

SELECT country, YEAR(hiredate) AS yearhired
FROM HR.Employees
WHERE yearhired >= 2003;

-- fails by trying to compute something based on a column alias (computations must be based on previous steps)

SELECT empid, country, YEAR(hiredate) AS yearhired, yearhired - 1 AS prevyear
FROM HR.Employees;

-- See the employees hired after 2003

SELECT * 
FROM HR.employees
WHERE hiredate >= '20030101';

-- Show the country, year (from hiredate), and total number of employees by country:

SELECT country, YEAR(hiredate) AS yearhired, COUNT(*) AS numemployees
FROM HR.Employees
WHERE hiredate >= '20030101'
GROUP BY country, YEAR(hiredate)
HAVING COUNT(*) >= 1
ORDER BY country, yearhired DESC;

-- Change COUNT(*) > 1 to see countries that have hired more than 1 per year