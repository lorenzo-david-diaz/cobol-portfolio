-- ============================================================
-- set3_update_answers_1-6.sql  (select-update-100-24)
-- My answers to the UPDATE exercises.
-- Level 1: Simple updates (UPDATE exercises 1-6)
--
-- BACKUP FIRST: these statements change the data in PRACTICE. Take a
-- backup (see select-update-100-24) or run inside a transaction and
-- ROLLBACK, so the next group starts from the same data.
--
-- Run with:    db2 connect to PRACTDB
--              db2 -tvf set3_update_answers_1-6.sql
-- Save the output for GitHub:
--              db2 -tvf set3_update_answers_1-6.sql -z set3_update_output_1-6.txt
-- ============================================================

SET SCHEMA PRACTICE;

-- ------------------------------------------------------------
-- UPDATE EXERCISE 1. Change the salary of employee '000010' to 75000.
-- ------------------------------------------------------------

SELECT EMPNO, LASTNAME, SALARY FROM PRACTICE.EMPLOYEE WHERE EMPNO = '000010';

UPDATE PRACTICE.EMPLOYEE SET SALARY = 75000 WHERE EMPNO = '000010';

SELECT EMPNO, LASTNAME, SALARY FROM PRACTICE.EMPLOYEE WHERE EMPNO = '000010';




-- ------------------------------------------------------------
-- UPDATE EXERCISE 2. Change the job of employee '000020' to 'MANAGER'.
-- ------------------------------------------------------------

-- Employee 000020 (THOMPSON) already has the job MANAGER, so this update
-- changes nothing: the rows before and after are identical.

SELECT EMPNO, LASTNAME, JOB FROM PRACTICE.EMPLOYEE WHERE EMPNO = '000020';

UPDATE PRACTICE.EMPLOYEE SET JOB = 'MANAGER' WHERE EMPNO = '000020';

SELECT EMPNO, LASTNAME, JOB FROM PRACTICE.EMPLOYEE WHERE EMPNO = '000020';




-- ------------------------------------------------------------
-- UPDATE EXERCISE 3. Set the BONUS of every employee in department 'D11' to
--              1000.
-- ------------------------------------------------------------

SELECT EMPNO, LASTNAME, WORKDEPT, BONUS FROM PRACTICE.EMPLOYEE WHERE WORKDEPT = 'D11' ORDER BY EMPNO;

UPDATE PRACTICE.EMPLOYEE SET BONUS = 1000 WHERE WORKDEPT = 'D11';

SELECT EMPNO, LASTNAME, WORKDEPT, BONUS FROM PRACTICE.EMPLOYEE WHERE WORKDEPT = 'D11' ORDER BY EMPNO;




-- ------------------------------------------------------------
-- UPDATE EXERCISE 4. Increase the salary of every employee by 5 percent.
-- ------------------------------------------------------------

-- The updates of one group are cumulative: employee 000010 already earns
-- 75000 from exercise 1, so after the 5 percent raise the salary is 78750.

SELECT EMPNO, LASTNAME, SALARY FROM PRACTICE.EMPLOYEE ORDER BY EMPNO;

UPDATE PRACTICE.EMPLOYEE SET SALARY = ROUND(SALARY * 1.05, 2);

SELECT EMPNO, LASTNAME, SALARY FROM PRACTICE.EMPLOYEE ORDER BY EMPNO;




-- ------------------------------------------------------------
-- UPDATE EXERCISE 5. Set COMM to 0 for all employees whose COMM is NULL.
-- ------------------------------------------------------------

SELECT EMPNO, LASTNAME, COMM FROM PRACTICE.EMPLOYEE WHERE COMM IS NULL ORDER BY EMPNO;

UPDATE PRACTICE.EMPLOYEE SET COMM = 0 WHERE COMM IS NULL;

-- Nobody had a commission of 0 before, so the same employees show up here.
SELECT EMPNO, LASTNAME, COMM FROM PRACTICE.EMPLOYEE WHERE COMM = 0 ORDER BY EMPNO;




-- ------------------------------------------------------------
-- UPDATE EXERCISE 6. Change the location of department 'A00' to 'BOGOTA' and
--              its name to 'HEADQUARTERS' in a single statement.
-- ------------------------------------------------------------

-- The department name is already HEADQUARTERS, so only LOCATION changes.

SELECT DEPTNO, DEPTNAME, LOCATION FROM PRACTICE.DEPARTMENT WHERE DEPTNO = 'A00';

UPDATE PRACTICE.DEPARTMENT SET LOCATION = 'BOGOTA', DEPTNAME = 'HEADQUARTERS' WHERE DEPTNO = 'A00';

SELECT DEPTNO, DEPTNAME, LOCATION FROM PRACTICE.DEPARTMENT WHERE DEPTNO = 'A00';
