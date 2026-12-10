-- ============================================================
-- set3_update_answers_7-12.sql  (select-update-100-24)
-- My answers to the UPDATE exercises.
-- Level 2: Conditions and expressions (UPDATE exercises 7-12)
--
-- BACKUP FIRST: these statements change the data in PRACTICE. Take a
-- backup (see select-update-100-24) or run inside a transaction and
-- ROLLBACK, so the next group starts from the same data.
--
-- Run with:    db2 connect to PRACTDB
--              db2 -tvf set3_update_answers_7-12.sql
-- Save the output for GitHub:
--              db2 -tvf set3_update_answers_7-12.sql -z set3_update_output_7-12.txt
-- ============================================================

SET SCHEMA PRACTICE;

-- ------------------------------------------------------------
-- UPDATE EXERCISE 7. Give a 10 percent raise to all employees with the job
--              'CLERK' earning less than 30000.
-- ------------------------------------------------------------

-- Five clerks earn less than 30000: QUINTANA, NICHOLLS, PIANKA, SANTOS and
-- RAMIREZ. LUCCHESSI and SMITH are clerks too, but earn more, so they stay.

SELECT EMPNO, LASTNAME, JOB, SALARY FROM PRACTICE.EMPLOYEE WHERE JOB = 'CLERK' AND SALARY < 30000 ORDER BY EMPNO;

UPDATE PRACTICE.EMPLOYEE SET SALARY = ROUND(SALARY * 1.10, 2) WHERE JOB = 'CLERK' AND SALARY < 30000;

SELECT EMPNO, LASTNAME, JOB, SALARY FROM PRACTICE.EMPLOYEE WHERE EMPNO IN ('000110', '000120', '000140', '000150', '000180') ORDER BY EMPNO;




-- ------------------------------------------------------------
-- UPDATE EXERCISE 8. Increase the BONUS by 500 for employees hired before
--              2010-01-01, treating NULL bonus as 0.
-- ------------------------------------------------------------

-- COALESCE turns a NULL bonus into 0 before adding 500 (NULL + 500 is NULL).
-- KWAN has no bonus, so she ends with 500.

SELECT EMPNO, LASTNAME, HIREDATE, BONUS FROM PRACTICE.EMPLOYEE WHERE HIREDATE < '2010-01-01' ORDER BY EMPNO;

UPDATE PRACTICE.EMPLOYEE SET BONUS = COALESCE(BONUS, 0) + 500 WHERE HIREDATE < '2010-01-01';

SELECT EMPNO, LASTNAME, HIREDATE, BONUS FROM PRACTICE.EMPLOYEE WHERE HIREDATE < '2010-01-01' ORDER BY EMPNO;




-- ------------------------------------------------------------
-- UPDATE EXERCISE 9. Convert all last names to upper case.
-- ------------------------------------------------------------

-- All the last names are already in upper case, so nothing changes. The
-- count of names that differ from their upper-case form is 0 before and after.

SELECT COUNT(*) AS NAMES_NOT_UPPER FROM PRACTICE.EMPLOYEE WHERE LASTNAME <> UPPER(LASTNAME);

UPDATE PRACTICE.EMPLOYEE SET LASTNAME = UPPER(LASTNAME);

SELECT COUNT(*) AS NAMES_NOT_UPPER FROM PRACTICE.EMPLOYEE WHERE LASTNAME <> UPPER(LASTNAME);




-- ------------------------------------------------------------
-- UPDATE EXERCISE 10. Set the end date of all projects that still have no
--              ENDDATE to the current date plus 30 days.
-- ------------------------------------------------------------

-- CURRENT DATE changes every day, so the new end dates depend on the day the
-- script is run. Projects that already have an end date are not touched.

SELECT PROJNO, PROJNAME, STARTDATE, ENDDATE FROM PRACTICE.PROJECT ORDER BY PROJNO;

UPDATE PRACTICE.PROJECT SET ENDDATE = CURRENT DATE + 30 DAYS WHERE ENDDATE IS NULL;

SELECT PROJNO, PROJNAME, STARTDATE, ENDDATE FROM PRACTICE.PROJECT ORDER BY PROJNO;




-- ------------------------------------------------------------
-- UPDATE EXERCISE 11. Replace the job value 'ANALYST' with 'SR ANALYST' for
--              employees with education level 18 or above.
-- ------------------------------------------------------------

-- Five employees are ANALYST. Four have education level 18 or above (KWAN,
-- ADAMSON, SANDERS, JOHNSON). CONNOR has level 17, so he stays ANALYST.

SELECT EMPNO, LASTNAME, JOB, EDLEVEL FROM PRACTICE.EMPLOYEE WHERE JOB = 'ANALYST' ORDER BY EMPNO;

UPDATE PRACTICE.EMPLOYEE SET JOB = 'SR ANALYST' WHERE JOB = 'ANALYST' AND EDLEVEL >= 18;

SELECT EMPNO, LASTNAME, JOB, EDLEVEL FROM PRACTICE.EMPLOYEE WHERE JOB IN ('ANALYST', 'SR ANALYST') ORDER BY EMPNO;




-- ------------------------------------------------------------
-- UPDATE EXERCISE 12. Set SALARY = SALARY + 2000 for employees whose WORKDEPT
--              is in ('D11', 'D21', 'E11') (use IN).
-- ------------------------------------------------------------

-- 15 employees: D11 (5), D21 (6) and E11 (4). The updates of one group are
-- cumulative, so the clerks raised in exercise 7 are raised again here.

SELECT EMPNO, LASTNAME, WORKDEPT, SALARY FROM PRACTICE.EMPLOYEE WHERE WORKDEPT IN ('D11', 'D21', 'E11') ORDER BY WORKDEPT, EMPNO;

UPDATE PRACTICE.EMPLOYEE SET SALARY = SALARY + 2000 WHERE WORKDEPT IN ('D11', 'D21', 'E11');

SELECT EMPNO, LASTNAME, WORKDEPT, SALARY FROM PRACTICE.EMPLOYEE WHERE WORKDEPT IN ('D11', 'D21', 'E11') ORDER BY WORKDEPT, EMPNO;
