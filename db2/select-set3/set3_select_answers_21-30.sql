--Level 3: Sorting, NULLs and LIKE (21–30)

-- ====================================================================
-- 21.	List employees ordered by LASTNAME ascending.
-- ====================================================================

SELECT * FROM PRACTICE.EMPLOYEE ORDER BY LASTNAME ASC;

-- ====================================================================
-- 22.	List employees ordered by SALARY descending.
-- ====================================================================

SELECT * FROM PRACTICE.EMPLOYEE ORDER BY SALARY DESC;

-- ====================================================================
-- 23.	List employees ordered by WORKDEPT, then by SALARY descending within each department.
-- ====================================================================

 SELECT * FROM PRACTICE.EMPLOYEE ORDER BY WORKDEPT, SALARY DESC;

-- =====================================================================
-- 24.	List employees whose last name starts with 'S'.
-- =====================================================================

SELECT * FROM PRACTICE.EMPLOYEE WHERE LASTNAME LIKE 'S%';

-- ======================================================================
-- 25.	List employees whose last name ends with 'SON'.
-- ======================================================================

 SELECT * FROM PRACTICE.EMPLOYEE WHERE LASTNAME LIKE '%SON';

-- ======================================================================
-- 26.	List employees whose first name contains the letter 'A'.
-- ======================================================================

SELECT * FROM PRACTICE.EMPLOYEE WHERE FIRSTNME LIKE '%A%';

-- ======================================================================
-- 27.	List employees whose first name has exactly 5 characters (use the underscore wildcard).
-- ======================================================================

SELECT * FROM PRACTICE.EMPLOYEE WHERE FIRSTNME LIKE '_____';

-- ======================================================================
-- 28.	List employees who have no commission (COMM IS NULL).
-- ======================================================================

SELECT * FROM PRACTICE.EMPLOYEE WHERE COMM IS NULL;

-- ======================================================================
-- 29.	List employees who have a bonus (BONUS IS NOT NULL).
-- ======================================================================

SELECT * FROM PRACTICE.EMPLOYEE WHERE BONUS IS NOT NULL;

-- ======================================================================
-- 30.	Show the 3 highest-paid employees (ORDER BY with FETCH FIRST 3 ROWS ONLY).
-- ======================================================================

SELECT * FROM PRACTICE.EMPLOYEE ORDER BY SALARY DESC FETCH FIRST 3 ROWS ONLY;
