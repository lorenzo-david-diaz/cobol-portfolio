-- ============================================================
-- load_data.sql  (select-update-100-24)
-- Loads the sample data used by the 100 SELECT and 24 UPDATE
-- exercises into the PRACTICE schema.
--
-- Run order:   1) script_to_create_tables.sql
--              2) load_data.sql   (this file)
--              3) constraints.sql (foreign keys, always last)
-- Run with:    db2 connect to PRACTDB
--              db2 -tvf load_data.sql
--
-- Rows loaded:
--   DEPARTMENT 6 | EMPLOYEE 20 | PROJECT 7
--   EMP_PROJ 18  | SALES 20    | NEW_SALARY 3
--
-- Edge cases built into the data:
--   * Department F22 has no employees and no manager (outer joins, NOT EXISTS)
--   * Employees 000100, 000120, 000150, 000180 and 000200 have no project
--   * NULL BONUS and COMM values in several employees (NULL handling)
--   * Salary tie: 000070 and 000080 (both designers in D11) earn 89750.00
--     (RANK vs DENSE_RANK, top earner per department)
--   * EMPLOYEE.REPORTS_TO forms a hierarchy under 000010 (recursive CTE)
--   * NEW_SALARY row 000999 matches no employee (MERGE ignores it)
--   * SALES covers four regions, 2025-2026 (ROLLUP, running totals)
--
-- Must run BEFORE constraints.sql: DEPARTMENT.MGRNO points to
-- employees that are inserted later in this file, so with the
-- foreign keys already in place the first insert fails (SQL0530N).
-- To reload data after the keys exist, use restore_data.sql.
--
-- Not re-runnable: running it twice fails with SQL0803N
-- (duplicate keys). Run drop_practice_tables.sql, then
-- script_to_create_tables.sql, then this file.
-- ============================================================

SET SCHEMA PRACTICE;

-- Department F22 intentionally has no employees and no manager
INSERT INTO DEPARTMENT (DEPTNO, DEPTNAME, MGRNO, LOCATION) VALUES
  ('A00', 'HEADQUARTERS',  '000010', 'NEW YORK'),
  ('B01', 'PLANNING',      '000020', 'NEW YORK'),
  ('D11', 'MANUFACTURING', '000050', 'CHICAGO'),
  ('D21', 'ADMINISTRATION','000060', 'CHICAGO'),
  ('E11', 'OPERATIONS',    '000040', 'DALLAS'),
  ('F22', 'BRANCH OFFICE', NULL,     'BOSTON');

INSERT INTO EMPLOYEE
 (EMPNO, FIRSTNME, LASTNAME, WORKDEPT, HIREDATE, JOB, EDLEVEL, SEX,
  BIRTHDATE, SALARY, BONUS, COMM, REPORTS_TO) VALUES
 ('000010','CHRISTINE','HAAS',      'A00','1995-01-01','MANAGER', 18,'F','1970-08-24',152750.00,1000.00,4220.00,NULL),
 ('000020','MICHAEL',  'THOMPSON',  'B01','2003-10-10','MANAGER', 18,'M','1978-02-02', 94250.00, 800.00,3300.00,'000010'),
 ('000030','SALLY',    'KWAN',      'A00','2005-04-05','ANALYST', 20,'F','1975-05-11', 98250.00,   NULL,3060.00,'000010'),
 ('000040','JOHN',     'GEYER',     'E11','1999-08-17','MANAGER', 16,'M','1955-09-15', 80175.00, 800.00,3214.00,'000010'),
 ('000050','IRVING',   'STERN',     'D11','2008-09-14','MANAGER', 16,'M','1975-01-07', 72250.00, 500.00,2580.00,'000010'),
 ('000060','EVA',      'PULASKI',   'D21','2006-09-30','MANAGER', 16,'F','1970-05-26', 96170.00, 700.00,2893.00,'000010'),
 ('000070','EILEEN',   'HENDERSON', 'D11','2011-08-15','DESIGNER',16,'F','1971-05-15', 89750.00, 600.00,2380.00,'000050'),
 ('000080','THEODORE', 'SPENSER',   'D11','2012-06-19','DESIGNER',14,'M','1980-12-18', 89750.00, 500.00,2092.00,'000050'),
 ('000090','VINCENZO', 'LUCCHESSI', 'D21','2010-05-16','CLERK',   12,'M','1979-11-05', 66500.00,   NULL,1900.00,'000060'),
 ('000100','SEAN',     'CONNOR',    'D21','2012-12-05','ANALYST', 17,'M','1981-10-18', 49250.00,   NULL,   NULL,'000060'),
 ('000110','DELORES',  'QUINTANA',  'D21','2013-07-28','CLERK',   14,'F','1985-09-15', 23800.00,   NULL,1904.00,'000060'),
 ('000120','HEATHER',  'NICHOLLS',  'D21','2014-12-15','CLERK',   12,'F','1988-01-19', 28420.00,   NULL,   NULL,'000060'),
 ('000130','BRUCE',    'ADAMSON',   'D21','2008-02-12','ANALYST', 18,'M','1977-05-17', 55280.00, 500.00,2022.00,'000060'),
 ('000140','ELIZABETH','PIANKA',    'E11','2016-10-11','CLERK',   12,'F','1990-04-12', 24680.00,   NULL,   NULL,'000040'),
 ('000150','MARIA',    'SANTOS',    'E11','2018-03-01','CLERK',   14,'F','1993-07-30', 27900.00,   NULL,1500.00,'000040'),
 ('000160','DAVID',    'SANDERS',   'E11','2020-06-22','ANALYST', 18,'M','1991-02-03', 58300.00, 400.00,1800.00,'000040'),
 ('000170','KIM',      'JOHNSON',   'B01','2019-01-14','ANALYST', 19,'F','1989-11-22', 61200.00,   NULL,2100.00,'000020'),
 ('000180','CARLOS',   'RAMIREZ',   'A00','2021-09-06','CLERK',   12,'M','1996-03-09', 29500.00,   NULL,   NULL,'000010'),
 ('000190','LUCY',     'WILSON',    'D11','2022-02-21','DESIGNER',16,'F','1994-12-01', 54300.00, 300.00,   NULL,'000050'),
 ('000200','PETER',    'SMITH',     'D11','2023-05-08','CLERK',   14,'M','1998-06-17', 31750.00,   NULL,   NULL,'000050');

INSERT INTO PROJECT
 (PROJNO, PROJNAME, DEPTNO, RESPEMP, STARTDATE, ENDDATE, BUDGET) VALUES
 ('AD1000','CORPORATE STRATEGY',     'A00','000010','2024-01-01',NULL,        500000.00),
 ('AD3100','ADMIN SERVICES',         'B01','000020','2024-01-01',NULL,        150000.00),
 ('AD3110','GENERAL ADMIN SYSTEMS',  'D21','000060','2024-02-01','2025-12-31',200000.00),
 ('MA2100','WELD LINE AUTOMATION',   'D11','000050','2023-06-01',NULL,        350000.00),
 ('MA2110','WELD LINE PROGRAMMING',  'D11','000070','2023-09-01','2025-06-30',120000.00),
 ('OP1000','OPERATION SUPPORT',      'E11','000040','2024-03-01',NULL,         90000.00),
 ('PL2100','WELD LINE PLANNING',     'B01','000030','2024-05-01','2026-03-31', 75000.00);

-- Employees 000100, 000120, 000150, 000180 and 000200 are not assigned to any project
INSERT INTO EMP_PROJ (EMPNO, PROJNO, HOURS, EMSTDATE, EMENDATE) VALUES
 ('000010','AD1000', 120.00,'2024-01-01',NULL),
 ('000030','AD1000',  80.00,'2024-01-15',NULL),
 ('000020','AD3100', 200.00,'2024-01-01',NULL),
 ('000170','AD3100', 100.00,'2024-02-01',NULL),
 ('000060','AD3110', 180.00,'2024-02-01','2025-12-31'),
 ('000090','AD3110', 600.00,'2024-02-01','2025-12-31'),
 ('000110','AD3110', 450.00,'2024-03-01','2025-12-31'),
 ('000130','AD3110', 300.00,'2024-03-01','2025-12-31'),
 ('000050','MA2100', 120.00,'2023-06-01',NULL),
 ('000070','MA2100', 350.00,'2023-06-01',NULL),
 ('000070','MA2110', 100.00,'2023-09-01','2025-06-30'),
 ('000080','MA2110', 500.00,'2023-09-01','2025-06-30'),
 ('000190','MA2110', 420.00,'2023-10-01','2025-06-30'),
 ('000040','OP1000', 150.00,'2024-03-01',NULL),
 ('000140','OP1000', 500.00,'2024-03-01',NULL),
 ('000160','OP1000', 400.00,'2024-04-01',NULL),
 ('000030','PL2100', 300.00,'2024-05-01','2026-03-31'),
 ('000170','PL2100', 250.00,'2024-05-01','2026-03-31');

-- Region totals: NORTH 198250, SOUTH 151400, EAST 107250, WEST 54550
INSERT INTO SALES (SALE_ID, SALES_DATE, EMPNO, REGION, AMOUNT) VALUES
 ( 1,'2025-01-15','000030','NORTH', 18500.00),
 ( 2,'2025-01-28','000160','SOUTH', 22000.00),
 ( 3,'2025-02-10','000170','EAST',  15250.00),
 ( 4,'2025-02-22','000030','NORTH', 30500.00),
 ( 5,'2025-03-05','000150','WEST',  12800.00),
 ( 6,'2025-03-19','000160','SOUTH', 27400.00),
 ( 7,'2025-04-02','000170','EAST',  19900.00),
 ( 8,'2025-04-25','000030','NORTH', 41000.00),
 ( 9,'2025-05-08','000150','WEST',   9800.00),
 (10,'2025-05-30','000160','SOUTH', 33200.00),
 (11,'2025-06-14','000170','EAST',  24600.00),
 (12,'2025-07-01','000030','NORTH', 28750.00),
 (13,'2025-07-19','000150','WEST',  14300.00),
 (14,'2025-08-07','000160','SOUTH', 38900.00),
 (15,'2025-09-12','000170','EAST',  21100.00),
 (16,'2025-10-03','000030','NORTH', 35200.00),
 (17,'2026-01-20','000160','SOUTH', 29900.00),
 (18,'2026-02-11','000170','EAST',  26400.00),
 (19,'2026-03-09','000150','WEST',  17650.00),
 (20,'2026-04-15','000030','NORTH', 44300.00);

-- Staging rows for UPDATE 20: the third row matches no employee on purpose
INSERT INTO NEW_SALARY (EMPNO, NEW_SAL) VALUES
 ('000090', 70000.00),
 ('000110', 25500.00),
 ('000999', 99999.00);

COMMIT;
