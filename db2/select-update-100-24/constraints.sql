-- ============================================================
-- constraints.sql  (select-update-100-24)
-- Adds the foreign keys and indexes of the PRACTICE schema.
--
-- Run order:   1) script_to_create_tables.sql
--              2) load_data.sql
--              3) constraints.sql   (this file, always last)
-- Run with:    db2 connect to PRACTDB
--              db2 -tvf constraints.sql
--
-- Why last: DEPARTMENT and EMPLOYEE reference each other
-- (DEPARTMENT.MGRNO -> EMPLOYEE, EMPLOYEE.WORKDEPT -> DEPARTMENT),
-- so the keys can only be added after both tables hold data.
--
-- Foreign keys (8):
--   FK_EMP_DEPT   EMPLOYEE.WORKDEPT    -> DEPARTMENT.DEPTNO
--   FK_EMP_MGR    EMPLOYEE.REPORTS_TO  -> EMPLOYEE.EMPNO
--   FK_DEPT_MGR   DEPARTMENT.MGRNO     -> EMPLOYEE.EMPNO
--   FK_PROJ_DEPT  PROJECT.DEPTNO       -> DEPARTMENT.DEPTNO
--   FK_PROJ_RESP  PROJECT.RESPEMP      -> EMPLOYEE.EMPNO
--   FK_EP_EMP     EMP_PROJ.EMPNO       -> EMPLOYEE.EMPNO
--   FK_EP_PROJ    EMP_PROJ.PROJNO      -> PROJECT.PROJNO
--   FK_SALES_EMP  SALES.EMPNO          -> EMPLOYEE.EMPNO
--
-- Indexes (3): IX_EMP_DEPT, IX_SALES_EMP, IX_EP_PROJ
--
-- Effect on the exercises: from now on an UPDATE or INSERT that
-- points to a missing department, employee or project fails with
-- SQL0530N. UPDATE exercise 16 must therefore use a department
-- that exists (for example D21 instead of E01).
--
-- Not re-runnable: a second run fails with SQL0601N (the
-- constraint or index already exists). To undo, drop the
-- constraints (ALTER TABLE ... DROP CONSTRAINT name) and the
-- indexes (DROP INDEX name).
-- If a key cannot be added because existing rows break it,
-- Db2 reports SQL0530N (the loaded data satisfies all 8 keys).
-- ============================================================

SET SCHEMA PRACTICE;

ALTER TABLE EMPLOYEE   ADD CONSTRAINT FK_EMP_DEPT  FOREIGN KEY (WORKDEPT)   REFERENCES DEPARTMENT (DEPTNO);
ALTER TABLE EMPLOYEE   ADD CONSTRAINT FK_EMP_MGR   FOREIGN KEY (REPORTS_TO) REFERENCES EMPLOYEE (EMPNO);
ALTER TABLE DEPARTMENT ADD CONSTRAINT FK_DEPT_MGR  FOREIGN KEY (MGRNO)      REFERENCES EMPLOYEE (EMPNO);
ALTER TABLE PROJECT    ADD CONSTRAINT FK_PROJ_DEPT FOREIGN KEY (DEPTNO)     REFERENCES DEPARTMENT (DEPTNO);
ALTER TABLE PROJECT    ADD CONSTRAINT FK_PROJ_RESP FOREIGN KEY (RESPEMP)    REFERENCES EMPLOYEE (EMPNO);
ALTER TABLE EMP_PROJ   ADD CONSTRAINT FK_EP_EMP    FOREIGN KEY (EMPNO)      REFERENCES EMPLOYEE (EMPNO);
ALTER TABLE EMP_PROJ   ADD CONSTRAINT FK_EP_PROJ   FOREIGN KEY (PROJNO)     REFERENCES PROJECT (PROJNO);
ALTER TABLE SALES      ADD CONSTRAINT FK_SALES_EMP FOREIGN KEY (EMPNO)      REFERENCES EMPLOYEE (EMPNO);

CREATE INDEX IX_EMP_DEPT  ON EMPLOYEE (WORKDEPT);
CREATE INDEX IX_SALES_EMP ON SALES (EMPNO, SALES_DATE);
CREATE INDEX IX_EP_PROJ   ON EMP_PROJ (PROJNO);

COMMIT;