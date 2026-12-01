-- ============================================================
-- drop_practice_tables.sql  (select-update-100-24)
-- Removes the six exercise tables and their *_BAK backups, so
-- the setup can be run again from script_to_create_tables.sql.
--
-- WARNING: this deletes the tables and all their data.
-- It does NOT drop the PRACTICE schema, because the schema also
-- holds the older tables DEPT and EMP, which are not part of
-- this exercise set.
--
-- Run with:    db2 connect to PRACTDB
--              db2 -tvf drop_practice_tables.sql
--
-- Errors SQL0204N ("object does not exist") are harmless: they
-- mean that table was already gone (for example, the *_BAK
-- tables when no backup was ever taken).
--
-- After it runs, start again with:
--   script_to_create_tables.sql, load_data.sql, constraints.sql
-- ============================================================

SET SCHEMA PRACTICE;

-- Exercise tables (children first)
DROP TABLE EMP_PROJ;
DROP TABLE SALES;
DROP TABLE NEW_SALARY;
DROP TABLE PROJECT;
ALTER TABLE DEPARTMENT DROP CONSTRAINT FK_DEPT_MGR;
DROP TABLE EMPLOYEE;
DROP TABLE DEPARTMENT;

-- Backup tables
DROP TABLE DEPARTMENT_BAK;
DROP TABLE EMPLOYEE_BAK;
DROP TABLE PROJECT_BAK;
DROP TABLE EMP_PROJ_BAK;
DROP TABLE SALES_BAK;
DROP TABLE NEW_SALARY_BAK;

COMMIT;
