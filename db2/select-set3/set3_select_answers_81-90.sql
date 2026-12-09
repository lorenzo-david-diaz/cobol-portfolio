-- ============================================================
-- set3_select_answers_81-90.sql  (select-update-100-24)
-- My answers to the SELECT exercises.
-- Level 9: Set operations, derived tables and CTEs (exercises 81-90)
--
-- Run with:    db2 connect to PRACTDB
--              db2 -tvf set3_select_answers_81-90.sql
-- Save the output for GitHub:
--              db2 -tvf set3_select_answers_81-90.sql -z set3_select_output_81-90.txt
-- ============================================================

SET SCHEMA PRACTICE;

-- ------------------------------------------------------------
-- EXERCISE 81. Combine last names from EMPLOYEE and manager last names from a
--              derived list, removing duplicates (UNION).
-- ------------------------------------------------------------
-- The derived list holds the last names of the department managers. Every
-- manager is also an employee, so UNION removes those repeats.

SELECT LASTNAME FROM PRACTICE.EMPLOYEE UNION SELECT M.LASTNAME FROM (SELECT E.LASTNAME FROM PRACTICE.EMPLOYEE E JOIN PRACTICE.DEPARTMENT D ON D.MGRNO = E.EMPNO) AS M ORDER BY LASTNAME;

-- ------------------------------------------------------------
-- EXERCISE 82. Produce a list of all employee numbers that appear in EMPLOYEE
--              or in SALES, keeping duplicates (UNION ALL).
-- ------------------------------------------------------------

SELECT EMPNO FROM PRACTICE.EMPLOYEE UNION ALL SELECT EMPNO FROM PRACTICE.SALES ORDER BY EMPNO;

-- ------------------------------------------------------------
-- EXERCISE 83. Find employee numbers that exist in both EMPLOYEE and SALES
--              (INTERSECT).
-- ------------------------------------------------------------

SELECT EMPNO FROM PRACTICE.EMPLOYEE INTERSECT SELECT EMPNO FROM PRACTICE.SALES ORDER BY EMPNO;

-- ------------------------------------------------------------
-- EXERCISE 84. Find employee numbers that exist in EMPLOYEE but not in SALES
--              (EXCEPT).
-- ------------------------------------------------------------

SELECT EMPNO FROM PRACTICE.EMPLOYEE EXCEPT SELECT EMPNO FROM PRACTICE.SALES ORDER BY EMPNO;

-- ------------------------------------------------------------
-- EXERCISE 85. Using a derived table (subquery in FROM), show the departments
--              whose average salary is above the overall average of
--              department averages.
-- ------------------------------------------------------------

SELECT T.WORKDEPT, T.AVG_SALARY FROM (SELECT WORKDEPT, DECIMAL(ROUND(AVG(SALARY), 2), 11, 2) AS AVG_SALARY FROM PRACTICE.EMPLOYEE GROUP BY WORKDEPT) AS T WHERE T.AVG_SALARY > (SELECT AVG(T2.AVG_SALARY) FROM (SELECT WORKDEPT, DECIMAL(ROUND(AVG(SALARY), 2), 11, 2) AS AVG_SALARY FROM PRACTICE.EMPLOYEE GROUP BY WORKDEPT) AS T2) ORDER BY T.WORKDEPT;

-- ------------------------------------------------------------
-- EXERCISE 86. Using a common table expression (WITH), calculate the total
--              sales per employee, then join to EMPLOYEE to show names.
-- ------------------------------------------------------------

WITH SALES_TOTAL AS (SELECT EMPNO, SUM(AMOUNT) AS TOTAL_SALES FROM PRACTICE.SALES GROUP BY EMPNO) SELECT E.EMPNO, E.FIRSTNME, E.LASTNAME, S.TOTAL_SALES FROM SALES_TOTAL S JOIN PRACTICE.EMPLOYEE E ON E.EMPNO = S.EMPNO ORDER BY S.TOTAL_SALES DESC;

-- ------------------------------------------------------------
-- EXERCISE 87. Using two CTEs, compute (a) total sales per region and (b) the
--              grand total, then show each region's percentage of the grand
--              total.
-- ------------------------------------------------------------
-- The amounts are cast to DECIMAL(15,2) before dividing so that Db2 keeps
-- the decimals of the division.

WITH REGION_TOTAL AS (SELECT REGION, SUM(AMOUNT) AS TOTAL_SALES FROM PRACTICE.SALES GROUP BY REGION), GRAND_TOTAL AS (SELECT SUM(AMOUNT) AS GRAND_SALES FROM PRACTICE.SALES) SELECT R.REGION, R.TOTAL_SALES, DECIMAL(ROUND(DECIMAL(R.TOTAL_SALES, 15, 2) * 100 / DECIMAL(G.GRAND_SALES, 15, 2), 2), 5, 2) AS PERCENT_OF_TOTAL FROM REGION_TOTAL R CROSS JOIN GRAND_TOTAL G ORDER BY R.TOTAL_SALES DESC;

-- ------------------------------------------------------------
-- EXERCISE 88. Show for each department the highest-paid employee (use a CTE
--              or a correlated subquery).
-- ------------------------------------------------------------
-- Correlated subquery. If two employees tie for the highest salary in a
-- department, both are shown.

SELECT E.WORKDEPT, E.EMPNO, E.LASTNAME, E.SALARY FROM PRACTICE.EMPLOYEE E WHERE E.SALARY = (SELECT MAX(E2.SALARY) FROM PRACTICE.EMPLOYEE E2 WHERE E2.WORKDEPT = E.WORKDEPT) ORDER BY E.WORKDEPT, E.LASTNAME;

-- ------------------------------------------------------------
-- EXERCISE 89. List employees with their department's average salary and the
--              difference from it, in one row each (join to an aggregated
--              derived table).
-- ------------------------------------------------------------

SELECT E.EMPNO, E.LASTNAME, E.WORKDEPT, E.SALARY, A.AVG_SALARY AS DEPT_AVG_SALARY, E.SALARY - A.AVG_SALARY AS DIFFERENCE FROM PRACTICE.EMPLOYEE E JOIN (SELECT WORKDEPT, DECIMAL(ROUND(AVG(SALARY), 2), 11, 2) AS AVG_SALARY FROM PRACTICE.EMPLOYEE GROUP BY WORKDEPT) AS A ON A.WORKDEPT = E.WORKDEPT ORDER BY E.WORKDEPT, E.EMPNO;

-- ------------------------------------------------------------
-- EXERCISE 90. Using a CTE, list the departments where the number of
--              employees is above the average number of employees per
--              department.
-- ------------------------------------------------------------
-- The average is taken over the departments that have employees (5 of them,
-- 20 employees, average 4). BRANCH OFFICE has no employees, so it is not
-- part of the average. The count is cast to DECIMAL so AVG does not truncate.

WITH DEPT_COUNT AS (SELECT WORKDEPT, COUNT(*) AS N FROM PRACTICE.EMPLOYEE GROUP BY WORKDEPT) SELECT WORKDEPT, N FROM DEPT_COUNT WHERE N > (SELECT AVG(DECIMAL(N, 9, 2)) FROM DEPT_COUNT) ORDER BY WORKDEPT;
