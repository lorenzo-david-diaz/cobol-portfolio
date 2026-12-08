-- Level 5: Aggregates (41–50)

-- ====================================================================
-- 41.	Count all employees.
-- ====================================================================

SELECT COUNT(*) AS NUMBER_OF_EMPLOYEES FROM PRACTICE.EMPLOYEE;

-- ====================================================================
-- 42.	Count how many employees have a commission (COUNT of a column versus COUNT(*)).
-- ====================================================================

SELECT COUNT(COMM) AS EMPLOYEES_WITH_COMMISSION FROM PRACTICE.EMPLOYEE;

-- ====================================================================
-- 43.	Find the minimum, maximum and average salary of all employees.
-- ====================================================================

SELECT MIN(SALARY) AS MIN_SALARY, MAX(SALARY) AS MAX_SALARY, DECIMAL(ROUND(AVG(SALARY), 2), 12, 2) AS AVERAGE_SALARY FROM PRACTICE.EMPLOYEE;
-- ====================================================================
-- 44.	Find the total of all salaries in department 'D11'.
-- ====================================================================

SELECT SUM(SALARY) AS TOTAL_SALARY_DEPARTMENT_D11 FROM PRACTICE.EMPLOYEE WHERE WORKDEPT = 'D11';

-- ====================================================================
-- 45.	Count the number of distinct jobs.
-- ====================================================================

SELECT COUNT(DISTINCT JOB) AS NUMBER_OF_DISTINCT_JOBS FROM PRACTICE.EMPLOYEE;

-- ====================================================================
-- 46.	Find the earliest and latest hire dates.
-- ====================================================================

SELECT MIN(HIREDATE) AS EARLIEST_HIRED_DATE, MAX(HIREDATE) AS LATEST_HIRED_DATE FROM PRACTICE.EMPLOYEE;

-- ====================================================================
-- 47.	Calculate the average bonus, counting NULLs as 0.
-- ====================================================================

SELECT DECIMAL(ROUND(AVG(COALESCE(BONUS, 0)), 2), 12, 2) AS AVERAGE_BONUS FROM PRACTICE.EMPLOYEE;

-- ====================================================================
-- 48.	Count the number of male and female employees (GROUP BY SEX).
-- ====================================================================

SELECT SEX, COUNT(*) AS COUNT FROM PRACTICE.EMPLOYEE GROUP BY SEX;

-- ====================================================================
-- 49.	Calculate the average salary for each department.
-- ====================================================================

SELECT WORKDEPT, DECIMAL(ROUND(AVG(SALARY), 2), 12, 2) AS AVG_SALARY FROM PRACTICE.EMPLOYEE GROUP BY WORKDEPT;

-- ====================================================================
-- 50.	Display, for each department, the number of employees, the minimum salary and the maximum salary.
-- ====================================================================

SELECT WORKDEPT, COUNT(*) AS N, MIN(SALARY) AS MIN_SAL, MAX(SALARY) AS MAX_SAL FROM PRACTICE.EMPLOYEE GROUP BY WORKDEPT;
