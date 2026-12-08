-- ============================================================
-- set3_select_answers.sql  (select-update-100-24)
-- My answers to the SELECT exercises.
-- Level 1: Basic retrieval (exercises 1-10)
--
-- Run with:    db2 connect to PRACTDB
--              db2 -tvf set3_select_answers.sql
-- Save the output for GitHub:
--              db2 -tvf set3_select_answers.sql -z set3_select_output.txt
-- ============================================================

SET SCHEMA PRACTICE;

-- ------------------------------------------------------------
-- EXERCISE 1. Display all columns and all rows from EMPLOYEE.
-- ------------------------------------------------------------
SELECT * FROM PRACTICE.EMPLOYEE;

-- ------------------------------------------------------------
-- EXERCISE 2. Display only FIRSTNME and LASTNAME of all employees.
-- ------------------------------------------------------------
SELECT FIRSTNME, LASTNAME FROM PRACTICE.EMPLOYEE;

-- ------------------------------------------------------------
-- EXERCISE 3. Display all columns of DEPARTMENT.
-- ------------------------------------------------------------
SELECT * FROM PRACTICE.DEPARTMENT;

-- ------------------------------------------------------------
-- EXERCISE 4. Display the distinct job titles found in EMPLOYEE.
-- ------------------------------------------------------------
SELECT DISTINCT JOB FROM PRACTICE.EMPLOYEE;

-- ------------------------------------------------------------
-- EXERCISE 5. Display the distinct WORKDEPT values in EMPLOYEE.
-- ------------------------------------------------------------
SELECT DISTINCT WORKDEPT FROM PRACTICE.EMPLOYEE;

-- ------------------------------------------------------------
-- EXERCISE 6. List employee numbers and salaries, using the
--             column aliases EMP_ID and PAY.
-- ------------------------------------------------------------
SELECT EMPNO AS EMP_ID, SALARY AS PAY FROM PRACTICE.EMPLOYEE;

-- ------------------------------------------------------------
-- EXERCISE 7. Show the project number and project name of all projects.
-- ------------------------------------------------------------
SELECT PROJNO, PROJNAME FROM PRACTICE.PROJECT;

-- ------------------------------------------------------------
-- EXERCISE 8. Display the first 5 rows of EMPLOYEE using FETCH FIRST.
-- Note: without ORDER BY, which 5 rows come first is not guaranteed.
-- ------------------------------------------------------------
SELECT * FROM PRACTICE.EMPLOYEE FETCH FIRST 5 ROWS ONLY;

-- ------------------------------------------------------------
-- EXERCISE 9. Display the current date, using SYSIBM.SYSDUMMY1.
-- ------------------------------------------------------------
SELECT CURRENT_DATE FROM SYSIBM.SYSDUMMY1;

-- ------------------------------------------------------------
-- EXERCISE 10. Display the string 'Hello Db2' and the number 42
--              in one row, using SYSIBM.SYSDUMMY1.
-- ------------------------------------------------------------
SELECT 'Hello Db2' AS GREETING, 42 AS ANSWER FROM SYSIBM.SYSDUMMY1;
