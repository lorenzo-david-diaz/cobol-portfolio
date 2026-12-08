-- ============================================================
-- set3_select_answers_51-60.sql  (select-update-100-24)
-- My answers to the SELECT exercises.
-- Level 6: GROUP BY, HAVING and CASE (exercises 51-60)
--
-- Run with:    db2 connect to PRACTDB
--              db2 -tvf set3_select_answers_51-60.sql
-- Save the output for GitHub:
--              db2 -tvf set3_select_answers_51-60.sql -z set3_select_output_51-60.txt
-- ============================================================

SET SCHEMA PRACTICE;

-- ------------------------------------------------------------
-- EXERCISE 51. Show departments having more than 5 employees (HAVING).
-- ------------------------------------------------------------
SELECT WORKDEPT, COUNT(*) AS EMP_COUNT FROM PRACTICE.EMPLOYEE GROUP BY WORKDEPT HAVING COUNT(*) > 5;

-- ------------------------------------------------------------
-- EXERCISE 52. Show departments whose average salary is above 55000.
-- ------------------------------------------------------------
SELECT WORKDEPT, CAST(ROUND(AVG(SALARY), 2) AS DECIMAL(10,2)) AS AVERAGE_SALARY FROM PRACTICE.EMPLOYEE GROUP BY WORKDEPT HAVING AVG(SALARY) > 55000;

-- ------------------------------------------------------------
-- EXERCISE 53. Show jobs for which the total salary cost is more than 200000.
-- ------------------------------------------------------------
SELECT JOB,       SUM(SALARY + COALESCE(BONUS, 0) + COALESCE(COMM, 0)) AS TOTAL_SALARY_COST FROM   PRACTICE.EMPLOYEE GROUP BY JOB HAVING SUM(SALARY + COALESCE(BONUS, 0) + COALESCE(COMM, 0)) > 200000;

-- ------------------------------------------------------------
-- EXERCISE 54. Show the number of employees by department and by sex
--              (two grouping columns).
-- ------------------------------------------------------------
SELECT WORKDEPT, SEX, COUNT(*) AS TOTAL FROM PRACTICE.EMPLOYEE WHERE SEX IN ('F','M') GROUP BY WORKDEPT, SEX  ORDER BY WORKDEPT, SEX;

-- ------------------------------------------------------------
-- EXERCISE 55. Show the number of employees hired in each year.
-- ------------------------------------------------------------
SELECT YEAR(HIREDATE) AS HIRE_YEAR, COUNT(*) AS EMPLOYEES_HIRED FROM PRACTICE.EMPLOYEE GROUP BY YEAR(HIREDATE) ORDER BY HIRE_YEAR;

-- ------------------------------------------------------------
-- EXERCISE 56. Using CASE, label each employee 'LOW' (salary under 30000),
--              'MEDIUM' (30000 to 60000) or 'HIGH' (above 60000).
-- ------------------------------------------------------------
SELECT EMPNO, SALARY, CASE WHEN SALARY < 30000 THEN 'LOW' WHEN SALARY BETWEEN 30000 AND 60000 THEN 'MEDIUM' WHEN SALARY > 60000 THEN 'HIGH' ELSE 'UNKNOWN' END AS SALARY_BAND FROM PRACTICE.EMPLOYEE;

-- ------------------------------------------------------------
-- EXERCISE 57. Count how many employees fall into each of the labels
--              created in exercise 56.
-- ------------------------------------------------------------
SELECT SALARY_BAND, COUNT(*) AS EMPLOYEE_COUNT FROM (SELECT CASE WHEN SALARY < 30000 THEN 'LOW' WHEN SALARY BETWEEN 30000 AND 60000 THEN 'MEDIUM' WHEN SALARY > 60000 THEN 'HIGH' ELSE 'UNKNOWN' END AS SALARY_BAND FROM PRACTICE.EMPLOYEE) AS T GROUP BY SALARY_BAND ORDER BY SALARY_BAND;

-- ------------------------------------------------------------
-- EXERCISE 58. Using CASE, calculate in one query the number of male and
--              the number of female employees as two columns per department.
-- ------------------------------------------------------------
SELECT WORKDEPT AS DEPARTMENT, COUNT(CASE WHEN SEX = 'F' THEN 1 END) AS FEMALE_COUNT, COUNT(CASE WHEN SEX = 'M' THEN 1 END) AS MALE_COUNT FROM PRACTICE.EMPLOYEE GROUP BY WORKDEPT ORDER BY WORKDEPT;

-- ------------------------------------------------------------
-- EXERCISE 59. Show the total sales amount for each region.
-- ------------------------------------------------------------
SELECT REGION, SUM(AMOUNT) AS TOTAL_SALES FROM PRACTICE.SALES GROUP BY REGION ORDER BY TOTAL_SALES DESC;

-- ------------------------------------------------------------
-- EXERCISE 60. Show the total sales amount for each region, only for regions
--              with total sales above 100000, ordered from highest to lowest.
-- ------------------------------------------------------------
SELECT REGION, SUM(AMOUNT) AS TOTAL_SALES FROM PRACTICE.SALES GROUP BY REGION HAVING SUM(AMOUNT) > 100000 ORDER BY TOTAL_SALES DESC;
