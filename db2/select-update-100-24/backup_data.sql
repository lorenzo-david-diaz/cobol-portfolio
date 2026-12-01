-- ============================================================
-- backup_data.sql  (select-update-100-24)
-- Copies the six exercise tables into *_BAK tables, so the
-- original data can be restored after UPDATE experiments.
--
-- Run it once, right after verification.sql shows the database
-- in its original state and BEFORE you start the UPDATE exercises:
--   db2 connect to PRACTDB
--   db2 -tvf backup_data.sql
--
-- Restore later with restore_data.sql.
--
-- Notes:
--   * A *_BAK table keeps the columns and data, not the keys,
--     indexes or constraints.
--   * Not re-runnable: if the *_BAK tables exist, the script fails
--     with SQL0601N. To refresh a backup, drop the *_BAK tables
--     first (see drop_practice_tables.sql, backup section).
-- ============================================================

SET SCHEMA PRACTICE;

CREATE TABLE DEPARTMENT_BAK AS (SELECT * FROM DEPARTMENT) WITH DATA;
CREATE TABLE EMPLOYEE_BAK   AS (SELECT * FROM EMPLOYEE)   WITH DATA;
CREATE TABLE PROJECT_BAK    AS (SELECT * FROM PROJECT)    WITH DATA;
CREATE TABLE EMP_PROJ_BAK   AS (SELECT * FROM EMP_PROJ)   WITH DATA;
CREATE TABLE SALES_BAK      AS (SELECT * FROM SALES)      WITH DATA;
CREATE TABLE NEW_SALARY_BAK AS (SELECT * FROM NEW_SALARY) WITH DATA;

COMMIT;
