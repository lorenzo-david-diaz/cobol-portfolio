-- ============================================================
-- script_to_create_tables.sql  (select-update-100-24)
-- Creates the PRACTICE schema, the five exercise tables and the
-- NEW_SALARY staging table for the Db2 exercises.
--
-- Run order:   1) script_to_create_tables.sql   (this file)
--              2) load_data.sql
--              3) constraints.sql
--              4) verification.sql
-- Run with:    db2 connect to PRACTDB
--              db2 -tvf script_to_create_tables.sql
--
-- Tables: DEPARTMENT, EMPLOYEE, PROJECT, EMP_PROJ, SALES, NEW_SALARY
--
-- Notes:
--   * CREATE SCHEMA fails with SQL0601N when the schema already
--     exists. That error is harmless: the script keeps going and
--     SET SCHEMA still puts the tables in PRACTICE.
--   * Do not comment out SET SCHEMA: without it the tables are
--     created in your own default schema and the other scripts
--     will not find them.
--   * Not re-runnable: a second run fails with SQL0601N for each
--     table. Run drop_practice_tables.sql first.
--   * The SQL PL block in UPDATE exercise 23 needs a different
--     terminator (for example db2 -td@ -vf block.sql).
-- ============================================================

CREATE SCHEMA PRACTICE;
SET SCHEMA PRACTICE;

CREATE TABLE DEPARTMENT (
  DEPTNO    CHAR(3)      NOT NULL,
  DEPTNAME  VARCHAR(40)  NOT NULL,
  MGRNO     CHAR(6),
  LOCATION  VARCHAR(30),
  PRIMARY KEY (DEPTNO)
);

CREATE TABLE EMPLOYEE (
  EMPNO      CHAR(6)       NOT NULL,
  FIRSTNME   VARCHAR(20)   NOT NULL,
  LASTNAME   VARCHAR(30)   NOT NULL,
  WORKDEPT   CHAR(3),
  HIREDATE   DATE,
  JOB        VARCHAR(15),
  EDLEVEL    SMALLINT,
  SEX        CHAR(1),
  BIRTHDATE  DATE,
  SALARY     DECIMAL(9,2),
  BONUS      DECIMAL(9,2),
  COMM       DECIMAL(9,2),
  REPORTS_TO CHAR(6),
  PRIMARY KEY (EMPNO),
  CONSTRAINT CK_SEX CHECK (SEX IN ('M','F'))
);

CREATE TABLE PROJECT (
  PROJNO    CHAR(6)       NOT NULL,
  PROJNAME  VARCHAR(40)   NOT NULL,
  DEPTNO    CHAR(3),
  RESPEMP   CHAR(6),
  STARTDATE DATE,
  ENDDATE   DATE,
  BUDGET    DECIMAL(11,2),
  PRIMARY KEY (PROJNO)
);

CREATE TABLE EMP_PROJ (
  EMPNO    CHAR(6)      NOT NULL,
  PROJNO   CHAR(6)      NOT NULL,
  HOURS    DECIMAL(6,2),
  EMSTDATE DATE,
  EMENDATE DATE,
  PRIMARY KEY (EMPNO, PROJNO)
);

CREATE TABLE SALES (
  SALE_ID    INTEGER       NOT NULL,
  SALES_DATE DATE          NOT NULL,
  EMPNO      CHAR(6)       NOT NULL,
  REGION     VARCHAR(10)   NOT NULL,
  AMOUNT     DECIMAL(11,2) NOT NULL,
  PRIMARY KEY (SALE_ID)
);

-- Staging table used by UPDATE exercise 20 (MERGE)

CREATE TABLE NEW_SALARY (
  EMPNO   CHAR(6)      NOT NULL,
  NEW_SAL DECIMAL(9,2) NOT NULL,
  PRIMARY KEY (EMPNO)
);
