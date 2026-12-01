-- ============================================================
-- restore_data.sql  (select-update-100-24)
-- Puts the six exercise tables back to the data saved by
-- backup_data.sql. Works with the foreign keys in place.
--
-- WARNING: it deletes ALL rows of the six tables and replaces
-- them with the backup. Any change made by your exercises is lost.
--
-- Run with:    db2 connect to PRACTDB
--              db2 -tvf restore_data.sql
-- Then run verification.sql to confirm the original state.
--
-- Why the order matters:
--   * Children are emptied before parents.
--   * DEPARTMENT.MGRNO points to EMPLOYEE and EMPLOYEE.WORKDEPT
--     points to DEPARTMENT, so the managers are set to NULL
--     first, and are put back after the employees exist.
--   * It does not touch the older tables DEPT and EMP.
-- ============================================================

SET SCHEMA PRACTICE;

-- 1) Empty the tables, children first
DELETE FROM EMP_PROJ;
DELETE FROM SALES;
DELETE FROM NEW_SALARY;
DELETE FROM PROJECT;
UPDATE DEPARTMENT SET MGRNO = NULL;
DELETE FROM EMPLOYEE;
DELETE FROM DEPARTMENT;

-- 2) Reload, parents first
INSERT INTO DEPARTMENT (DEPTNO, DEPTNAME, MGRNO, LOCATION)
  SELECT DEPTNO, DEPTNAME, CAST(NULL AS CHAR(6)), LOCATION FROM DEPARTMENT_BAK;

INSERT INTO EMPLOYEE SELECT * FROM EMPLOYEE_BAK;

UPDATE DEPARTMENT D
   SET MGRNO = (SELECT B.MGRNO FROM DEPARTMENT_BAK B WHERE B.DEPTNO = D.DEPTNO);

INSERT INTO PROJECT    SELECT * FROM PROJECT_BAK;
INSERT INTO EMP_PROJ   SELECT * FROM EMP_PROJ_BAK;
INSERT INTO SALES      SELECT * FROM SALES_BAK;
INSERT INTO NEW_SALARY SELECT * FROM NEW_SALARY_BAK;

COMMIT;
