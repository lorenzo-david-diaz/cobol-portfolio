-- ============================================================
-- set3_update_answers_19-24.sql  (select-update-100-24)
-- My answers to the UPDATE exercises.
-- Level 4: Advanced techniques (UPDATE exercises 19-24)
--
-- BACKUP FIRST: these statements change the data in PRACTICE. Take a
-- backup (see select-update-100-24) or run inside a transaction and
-- ROLLBACK, so the next group starts from the same data.
--
-- Run with:    db2 connect to PRACTDB
--              db2 +c -td@ -vf set3_update_answers_19-24.sql
-- Save the output for GitHub:
--              db2 +c -td@ -vf set3_update_answers_19-24.sql -z set3_update_output_19-24.txt
--
-- Every statement of this script ends with the at sign instead of a
-- semicolon, because the block of exercise 23 contains semicolons inside it.
-- The option +c turns autocommit off: each exercise ends with its own COMMIT
-- (or ROLLBACK in exercise 24).
-- ============================================================

SET SCHEMA PRACTICE@

-- ------------------------------------------------------------
-- UPDATE EXERCISE 19. Reduce BONUS to NULL for employees who have no sales in
--              SALES (NOT EXISTS) while setting COMM to 0 in the same
--              statement.
-- ------------------------------------------------------------

-- Four employees have sales (KWAN, SANTOS, SANDERS, JOHNSON). The other 16
-- get BONUS = NULL and COMM = 0 in one statement. The four keep their values.

SELECT EMPNO, LASTNAME, BONUS, COMM FROM PRACTICE.EMPLOYEE ORDER BY EMPNO@

UPDATE PRACTICE.EMPLOYEE E SET BONUS = NULL, COMM = 0 WHERE NOT EXISTS (SELECT 1 FROM PRACTICE.SALES S WHERE S.EMPNO = E.EMPNO)@

SELECT EMPNO, LASTNAME, BONUS, COMM FROM PRACTICE.EMPLOYEE ORDER BY EMPNO@

COMMIT@




-- ------------------------------------------------------------
-- UPDATE EXERCISE 20. Use a MERGE statement to update the SALARY of employees
--              from a staging table NEW_SALARY(EMPNO, NEW_SAL), and insert
--              nothing when no match is found.
-- ------------------------------------------------------------

-- MERGE with only a WHEN MATCHED branch: employees found in NEW_SALARY get
-- the new salary, and nothing is inserted for an EMPNO that has no match.
-- The employee count must be 20 before and after.

SELECT EMPNO, NEW_SAL FROM PRACTICE.NEW_SALARY ORDER BY EMPNO@

SELECT E.EMPNO, E.LASTNAME, E.SALARY FROM PRACTICE.EMPLOYEE E WHERE E.EMPNO IN (SELECT EMPNO FROM PRACTICE.NEW_SALARY) ORDER BY E.EMPNO@

SELECT COUNT(*) AS EMPLOYEES FROM PRACTICE.EMPLOYEE@

MERGE INTO PRACTICE.EMPLOYEE T USING PRACTICE.NEW_SALARY S ON T.EMPNO = S.EMPNO WHEN MATCHED THEN UPDATE SET SALARY = S.NEW_SAL@

SELECT E.EMPNO, E.LASTNAME, E.SALARY FROM PRACTICE.EMPLOYEE E WHERE E.EMPNO IN (SELECT EMPNO FROM PRACTICE.NEW_SALARY) ORDER BY E.EMPNO@

SELECT COUNT(*) AS EMPLOYEES FROM PRACTICE.EMPLOYEE@

COMMIT@




-- ------------------------------------------------------------
-- UPDATE EXERCISE 21. Use SELECT * FROM FINAL TABLE (UPDATE ...) to raise
--              salaries of department 'D11' by 4 percent and return the new
--              values in one step.
-- ------------------------------------------------------------

-- FINAL TABLE returns the rows as they are after the update, in the same
-- statement. The last SELECT confirms the new salaries were stored.

SELECT EMPNO, LASTNAME, WORKDEPT, SALARY FROM PRACTICE.EMPLOYEE WHERE WORKDEPT = 'D11' ORDER BY EMPNO@

SELECT EMPNO, LASTNAME, WORKDEPT, SALARY FROM FINAL TABLE (UPDATE PRACTICE.EMPLOYEE SET SALARY = ROUND(SALARY * 1.04, 2) WHERE WORKDEPT = 'D11') ORDER BY EMPNO@

SELECT EMPNO, LASTNAME, WORKDEPT, SALARY FROM PRACTICE.EMPLOYEE WHERE WORKDEPT = 'D11' ORDER BY EMPNO@

COMMIT@




-- ------------------------------------------------------------
-- UPDATE EXERCISE 22. Use SELECT * FROM OLD TABLE (UPDATE ...) to capture the
--              previous salary values before applying a 6 percent raise to a
--              department of your choice.
-- ------------------------------------------------------------

-- OLD TABLE returns the rows as they were before the update. The department
-- chosen is E11. The second SELECT shows the new salaries (6 percent more).

SELECT EMPNO, LASTNAME, WORKDEPT, SALARY FROM OLD TABLE (UPDATE PRACTICE.EMPLOYEE SET SALARY = ROUND(SALARY * 1.06, 2) WHERE WORKDEPT = 'E11') ORDER BY EMPNO@

SELECT EMPNO, LASTNAME, WORKDEPT, SALARY FROM PRACTICE.EMPLOYEE WHERE WORKDEPT = 'E11' ORDER BY EMPNO@

COMMIT@




-- ------------------------------------------------------------
-- UPDATE EXERCISE 23. Declare a cursor FOR UPDATE OF SALARY in an SQL PL
--              block (or embedded SQL), fetch each employee from department
--              'D21' and apply UPDATE ... WHERE CURRENT OF to give a raise
--              only if the salary is below the department average.
-- ------------------------------------------------------------

-- A cursor declared FOR UPDATE OF SALARY walks through department D21. Each
-- employee below the department average gets a 5 percent raise through
-- UPDATE ... WHERE CURRENT OF. The average is calculated once, before the
-- loop, so the raises do not move it.

SELECT DECIMAL(ROUND(AVG(SALARY), 2), 11, 2) AS D21_AVG_SALARY FROM PRACTICE.EMPLOYEE WHERE WORKDEPT = 'D21'@

SELECT EMPNO, LASTNAME, SALARY FROM PRACTICE.EMPLOYEE WHERE WORKDEPT = 'D21' ORDER BY EMPNO@

BEGIN
  DECLARE v_empno  CHAR(6);
  DECLARE v_salary DECIMAL(9,2);
  DECLARE v_avg    DECIMAL(11,2);
  DECLARE v_at_end SMALLINT DEFAULT 0;
  DECLARE c1 CURSOR FOR
    SELECT EMPNO, SALARY FROM PRACTICE.EMPLOYEE WHERE WORKDEPT = 'D21'
    FOR UPDATE OF SALARY;
  DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_at_end = 1;

  SELECT ROUND(AVG(SALARY), 2) INTO v_avg
    FROM PRACTICE.EMPLOYEE WHERE WORKDEPT = 'D21';

  OPEN c1;
  FETCH c1 INTO v_empno, v_salary;
  WHILE v_at_end = 0 DO
    IF v_salary < v_avg THEN
      UPDATE PRACTICE.EMPLOYEE
         SET SALARY = ROUND(SALARY * 1.05, 2)
       WHERE CURRENT OF c1;
    END IF;
    FETCH c1 INTO v_empno, v_salary;
  END WHILE;
  CLOSE c1;
END@

SELECT EMPNO, LASTNAME, SALARY FROM PRACTICE.EMPLOYEE WHERE WORKDEPT = 'D21' ORDER BY EMPNO@

COMMIT@




-- ------------------------------------------------------------
-- UPDATE EXERCISE 24. In a single transaction: (a) raise the salary of the
--              top 3 earners in each department by 5 percent, using a CTE or
--              subselect with ROW_NUMBER() to identify them, (b) verify the
--              result with a SELECT, then (c) either COMMIT or ROLLBACK.
--              Describe what would happen to concurrent readers under
--              different isolation levels (UR, CS, RS, RR).
-- ------------------------------------------------------------

-- One transaction (autocommit is off because of +c):
--   (a) raise by 5 percent the 3 best-paid employees of every department,
--       using ROW_NUMBER() in a subselect to find them;
--   (b) verify the result with a SELECT;
--   (c) end with ROLLBACK, so the raises are undone. The last SELECT proves
--       it. To keep the raises, replace ROLLBACK with COMMIT.
-- 14 employees are affected: 3 + 2 + 3 + 3 + 3 (B01 has only two).
--
-- What concurrent readers would see, depending on their isolation level,
-- while this transaction is open and has not committed yet:
--   UR (Uncommitted Read): the reader takes no row locks and does not wait,
--      but it can see the raised salaries before they are committed (a dirty
--      read). If we then ROLLBACK, it has seen values that never existed.
--   CS (Cursor Stability, the default): the reader never sees uncommitted
--      data. With the default "currently committed" behavior of recent Db2
--      versions it does not wait either: it gets the last committed salary.
--      Without that setting it waits for the lock held by our update.
--   RS (Read Stability): the reader sees only committed data and keeps locks
--      on the rows it read until its own commit. It waits if it needs a row
--      that our update has locked, and our update waits for rows it holds.
--      New rows can still appear between its reads (phantoms).
--   RR (Repeatable Read): like RS, but it locks every row it examines until
--      commit, even the ones that do not qualify, so no phantoms appear. It
--      gives the strongest consistency and the most waiting for the writers.

SELECT WORKDEPT, EMPNO, LASTNAME, SALARY FROM (SELECT WORKDEPT, EMPNO, LASTNAME, SALARY, ROW_NUMBER() OVER (PARTITION BY WORKDEPT ORDER BY SALARY DESC, EMPNO) AS RN FROM PRACTICE.EMPLOYEE) AS T WHERE RN <= 3 ORDER BY WORKDEPT, SALARY DESC, EMPNO@

UPDATE PRACTICE.EMPLOYEE SET SALARY = ROUND(SALARY * 1.05, 2) WHERE EMPNO IN (SELECT EMPNO FROM (SELECT EMPNO, ROW_NUMBER() OVER (PARTITION BY WORKDEPT ORDER BY SALARY DESC, EMPNO) AS RN FROM PRACTICE.EMPLOYEE) AS T WHERE RN <= 3)@

-- (b) verify: the same 14 employees, now with the raise
SELECT WORKDEPT, EMPNO, LASTNAME, SALARY FROM (SELECT WORKDEPT, EMPNO, LASTNAME, SALARY, ROW_NUMBER() OVER (PARTITION BY WORKDEPT ORDER BY SALARY DESC, EMPNO) AS RN FROM PRACTICE.EMPLOYEE) AS T WHERE RN <= 3 ORDER BY WORKDEPT, SALARY DESC, EMPNO@

-- (c) undo everything
ROLLBACK@

-- after the ROLLBACK the salaries are back to their values before the raise
SELECT WORKDEPT, EMPNO, LASTNAME, SALARY FROM (SELECT WORKDEPT, EMPNO, LASTNAME, SALARY, ROW_NUMBER() OVER (PARTITION BY WORKDEPT ORDER BY SALARY DESC, EMPNO) AS RN FROM PRACTICE.EMPLOYEE) AS T WHERE RN <= 3 ORDER BY WORKDEPT, SALARY DESC, EMPNO@

COMMIT@
