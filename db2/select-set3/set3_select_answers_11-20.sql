-- Level 2: Filtering with WHERE (11–20)
-- ====================================================================
-- 
-- ====================================================================
-- 11.	List employees whose salary is greater than 50000
-- ====================================================================

SELECT * FROM PRACTICE.EMPLOYEE WHERE SALARY > 50000;

-- ====================================================================
-- 12.	List employees who work in department 'D11'.
-- ====================================================================

SELECT * FROM PRACTICE.EMPLOYEE WHERE WORKDEPT = 'D11';

-- ====================================================================
-- 13.	List employees whose job is 'CLERK'.
-- ====================================================================

SELECT * FROM PRACTICE.EMPLOYEE WHERE JOB = 'CLERK';

-- =====================================================================
-- 14.	List employees who are female (SEX = 'F').
-- =====================================================================

SELECT * FROM PRACTICE.EMPLOYEE WHERE SEX  = 'F';

-- ====================================================================
-- 15.	List employees hired after 2015-01-01.
    -- ================================================================

SELECT * FROM PRACTICE.EMPLOYEE WHERE HIREDATE > '2015-01-01';

-- ====================================================================
-- 16.	List employees whose salary is between 30000 and 60000 (use BETWEEN).
-- ====================================================================

 SELECT * FROM PRACTICE.EMPLOYEE WHERE SALARY BETWEEN 30000 AND 60000;

-- ====================================================================
-- 17.	List employees whose job is 'CLERK' or 'ANALYST' (use OR).
-- ====================================================================

 SELECT * FROM PRACTICE.EMPLOYEE WHERE JOB = 'CLERK' OR JOB = 'ANALYST';

-- ====================================================================
-- 18.	List employees whose job is in ('MANAGER', 'DESIGNER', 'ANALYST') (use IN).
-- ====================================================================

SELECT * FROM PRACTICE.EMPLOYEE WHERE JOB IN ('MANAGER', 'DESIGNER', 'ANALYST');

-- ====================================================================
-- 19.	List employees who are not in department 'A00'.
-- ====================================================================

SELECT * FROM PRACTICE.EMPLOYEE WHERE WORKDEPT <> 'A00';

-- ====================================================================
-- 20.	List employees who work in department 'D21' and earn more than 40000.
-- ====================================================================

SELECT * FROM PRACTICE.EMPLOYEE WHERE WORKDEPT = 'D21' AND SALARY > 40000;
