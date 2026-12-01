-- ============================================================
-- verification.sql  (select-update-100-24)
-- Checks that the practice database is in its original state.
--
-- Run with:    db2 connect to PRACTDB
--              db2 -tvf verification.sql
--
-- Every row should show ACTUAL equal to EXPECTED.
-- Run it after constraints.sql, and again after restore_data.sql.
-- Once you start the UPDATE exercises, some values will differ
-- on purpose.
-- ============================================================

SET SCHEMA PRACTICE;

-- 1) Row counts
SELECT 'DEPARTMENT' AS TBL, COUNT(*) AS ACTUAL, 6 AS EXPECTED FROM DEPARTMENT
UNION ALL SELECT 'EMPLOYEE',   COUNT(*), 20 FROM EMPLOYEE
UNION ALL SELECT 'PROJECT',    COUNT(*),  7 FROM PROJECT
UNION ALL SELECT 'EMP_PROJ',   COUNT(*), 18 FROM EMP_PROJ
UNION ALL SELECT 'SALES',      COUNT(*), 20 FROM SALES
UNION ALL SELECT 'NEW_SALARY', COUNT(*),  3 FROM NEW_SALARY;

-- 2) Shape of the data that the exercises rely on
SELECT 'EMPLOYEES WITHOUT A PROJECT' AS CHECK_NAME, COUNT(*) AS ACTUAL, 5 AS EXPECTED
FROM EMPLOYEE E
WHERE NOT EXISTS (SELECT 1 FROM EMP_PROJ P WHERE P.EMPNO = E.EMPNO)
UNION ALL
SELECT 'DEPARTMENTS WITHOUT EMPLOYEES', COUNT(*), 1
FROM DEPARTMENT D
WHERE NOT EXISTS (SELECT 1 FROM EMPLOYEE E WHERE E.WORKDEPT = D.DEPTNO)
UNION ALL
SELECT 'EMPLOYEES EARNING 89750 (SALARY TIE)', COUNT(*), 2
FROM EMPLOYEE WHERE SALARY = 89750
UNION ALL
SELECT 'EMPLOYEES WITH NULL BONUS', COUNT(*), 10
FROM EMPLOYEE WHERE BONUS IS NULL;

-- 3) Foreign keys on the exercise tables (0 before constraints.sql, 8 after)
SELECT 'FOREIGN KEYS' AS CHECK_NAME, COUNT(*) AS ACTUAL, 8 AS EXPECTED
FROM SYSCAT.REFERENCES
WHERE TABSCHEMA = 'PRACTICE'
  AND TABNAME IN ('DEPARTMENT','EMPLOYEE','PROJECT','EMP_PROJ','SALES');
