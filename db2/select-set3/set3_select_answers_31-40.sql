-- Level 4: Expressions and scalar functions (31–40)

-- ====================================================================
-- 31.	Display each employee's full name as FIRSTNME concatenated with a space and LASTNAME (use CONCAT or ||).
-- ====================================================================

SELECT E.*, FIRSTNME || ' ' || LASTNAME AS FULL_NAME FROM PRACTICE.EMPLOYEE E;

-- =====================================================================
-- 32.	Display each employee's monthly salary (SALARY / 12), rounded to 2 decimals.
-- =====================================================================

SELECT E.*, ROUND(SALARY / 12, 2) AS MONTHLY_SALARY FROM PRACTICE.EMPLOYEE E;

-- ======================================================================
-- 33.	Display each employee's total compensation (SALARY + BONUS + COMM), treating NULLs as 0 (use COALESCE or VALUE).
-- ======================================================================

SELECT E.*, COALESCE(SALARY, 0) + COALESCE(BONUS, 0) + COALESCE(COMM, 0) AS TOTAL_COMPENSATION FROM PRACTICE.EMPLOYEE E;

-- ======================================================================
-- 34.	Display last names in upper case and first names in lower case (UPPER, LOWER).
-- ======================================================================

SELECT E.*, UPPER(LASTNAME) AS LASTNAME_UPPER, LOWER(FIRSTNME) AS FIRSTNME_LOWER FROM PRACTICE.EMPLOYEE E;

-- ======================================================================
-- 35.	Display the first 3 characters of each last name (SUBSTR or LEFT).
-- ======================================================================

SELECT E.*, LEFT(LASTNAME, 3) AS FIRST_3_CHARS FROM PRACTICE.EMPLOYEE E;

-- ======================================================================
-- 36.	Display each last name together with its length (LENGTH).
-- ======================================================================

SELECT E.*, LENGTH(LASTNAME) AS NAME_LENGTH FROM PRACTICE.EMPLOYEE E;

-- ======================================================================
-- 37.	Display the year in which each employee was hired (YEAR).
-- ======================================================================

SELECT E.*, YEAR(HIREDATE) AS HIRE_YEAR FROM PRACTICE.EMPLOYEE E;

-- =====================================================================
-- 38.	Display each employee's age in whole years today (use YEAR, MONTH, DAY or TIMESTAMPDIFF).
-- =====================================================================

SELECT E.*, YEAR(CURRENT TIMESTAMP) - YEAR(E.BIRTHDATE) - CASE WHEN MONTH(CURRENT TIMESTAMP) < MONTH(E.BIRTHDATE) OR (MONTH(CURRENT TIMESTAMP) = MONTH(E.BIRTHDATE) AND DAY(CURRENT TIMESTAMP) < DAY(E.BIRTHDATE)) THEN 1 ELSE 0 END AS AGE FROM PRACTICE.EMPLOYEE E;

-- =====================================================================
-- 39.	Display the hire date of each employee plus 90 days (date arithmetic with DAYS).
-- =====================================================================

SELECT EMPNO, HIREDATE, HIREDATE + 90 DAYS AS NEW_HIREDATE FROM PRACTICE.EMPLOYEE;

-- =====================================================================
-- 40.	Display each employee's SALARY rounded to the nearest thousand (ROUND with a negative digit count).
-- =====================================================================

SELECT E.*, ROUND(SALARY, -3) AS ROUNDED_SALARY FROM PRACTICE.EMPLOYEE E;
