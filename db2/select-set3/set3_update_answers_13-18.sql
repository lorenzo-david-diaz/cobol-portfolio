-- ============================================================
-- set3_update_answers_13-18.sql  (select-update-100-24)
-- My answers to the UPDATE exercises.
-- Level 3: CASE, subselects and multiple columns (UPDATE exercises 13-18)
--
-- BACKUP FIRST: these statements change the data in PRACTICE. Take a
-- backup (see select-update-100-24) or run inside a transaction and
-- ROLLBACK, so the next group starts from the same data.
--
-- Run with:    db2 connect to PRACTDB
--              db2 -tvf set3_update_answers_13-18.sql
-- Save the output for GitHub:
--              db2 -tvf set3_update_answers_13-18.sql -z set3_update_output_13-18.txt
-- ============================================================

SET SCHEMA PRACTICE;

-- ------------------------------------------------------------
-- UPDATE EXERCISE 13. Using one UPDATE with CASE, give a 3 percent raise to
--              salaries below 40000, 5 percent to salaries from 40000 to
--              70000, and 2 percent to the rest.
-- ------------------------------------------------------------

-- Under 40000 gets 3 percent, 40000 to 70000 gets 5 percent, and anything
-- above 70000 gets 2 percent, all in one statement.

SELECT EMPNO, LASTNAME, SALARY FROM PRACTICE.EMPLOYEE ORDER BY EMPNO;

UPDATE PRACTICE.EMPLOYEE SET SALARY = ROUND(CASE WHEN SALARY < 40000 THEN SALARY * 1.03 WHEN SALARY <= 70000 THEN SALARY * 1.05 ELSE SALARY * 1.02 END, 2);

SELECT EMPNO, LASTNAME, SALARY FROM PRACTICE.EMPLOYEE ORDER BY EMPNO;




-- ------------------------------------------------------------
-- UPDATE EXERCISE 14. Set each employee's BONUS to the average salary of
--              their department divided by 100, using a correlated subselect
--              in SET.
-- ------------------------------------------------------------

-- The average salary of each department (after the raises of exercise 13),
-- divided by 100, becomes the bonus of every employee of that department.
-- For A00 the average is 95468.33, so the bonus is 954.68.

SELECT EMPNO, LASTNAME, WORKDEPT, SALARY, BONUS FROM PRACTICE.EMPLOYEE ORDER BY WORKDEPT, EMPNO;

UPDATE PRACTICE.EMPLOYEE E SET BONUS = (SELECT ROUND(AVG(E2.SALARY) / 100, 2) FROM PRACTICE.EMPLOYEE E2 WHERE E2.WORKDEPT = E.WORKDEPT);

SELECT EMPNO, LASTNAME, WORKDEPT, SALARY, BONUS FROM PRACTICE.EMPLOYEE ORDER BY WORKDEPT, EMPNO;




-- ------------------------------------------------------------
-- UPDATE EXERCISE 15. Set the salary of employee '000100' equal to the
--              maximum salary in his own department.
-- ------------------------------------------------------------

-- CONNOR (000100) works in D21. His salary becomes the highest salary of
-- D21, which is PULASKI's after exercise 13 (96170 x 1.02 = 98093.40).

SELECT EMPNO, LASTNAME, WORKDEPT, SALARY FROM PRACTICE.EMPLOYEE WHERE WORKDEPT = 'D21' ORDER BY SALARY DESC, EMPNO;

UPDATE PRACTICE.EMPLOYEE E SET SALARY = (SELECT MAX(E2.SALARY) FROM PRACTICE.EMPLOYEE E2 WHERE E2.WORKDEPT = E.WORKDEPT) WHERE E.EMPNO = '000100';

SELECT EMPNO, LASTNAME, WORKDEPT, SALARY FROM PRACTICE.EMPLOYEE WHERE WORKDEPT = 'D21' ORDER BY SALARY DESC, EMPNO;




-- ------------------------------------------------------------
-- UPDATE EXERCISE 16. Update EMPLOYEE so that WORKDEPT becomes 'E01' for all
--              employees working on project 'AD3100' (WHERE with IN or EXISTS
--              subquery).
-- ------------------------------------------------------------

-- Project AD3100 (ADMIN SERVICES) has two employees: THOMPSON and JOHNSON.
-- Department E01 does not exist in DEPARTMENT, and WORKDEPT has a foreign key
-- to DEPARTMENT, so the first UPDATE is expected to FAIL with SQL0530N and
-- change nothing. Then department E01 is created and the same UPDATE is run
-- again, this time successfully.

SELECT EMPNO, LASTNAME, WORKDEPT FROM PRACTICE.EMPLOYEE WHERE EMPNO IN (SELECT EMPNO FROM PRACTICE.EMP_PROJ WHERE PROJNO = 'AD3100') ORDER BY EMPNO;

UPDATE PRACTICE.EMPLOYEE SET WORKDEPT = 'E01' WHERE EMPNO IN (SELECT EMPNO FROM PRACTICE.EMP_PROJ WHERE PROJNO = 'AD3100');

INSERT INTO PRACTICE.DEPARTMENT (DEPTNO, DEPTNAME, MGRNO, LOCATION) VALUES ('E01', 'SUPPORT SERVICES', NULL, 'NEW YORK');

UPDATE PRACTICE.EMPLOYEE SET WORKDEPT = 'E01' WHERE EMPNO IN (SELECT EMPNO FROM PRACTICE.EMP_PROJ WHERE PROJNO = 'AD3100');

SELECT EMPNO, LASTNAME, WORKDEPT FROM PRACTICE.EMPLOYEE WHERE EMPNO IN (SELECT EMPNO FROM PRACTICE.EMP_PROJ WHERE PROJNO = 'AD3100') ORDER BY EMPNO;




-- ------------------------------------------------------------
-- UPDATE EXERCISE 17. Update both SALARY and BONUS at once using the
--              row-value syntax SET (SALARY, BONUS) = (SELECT ... FROM ...)
--              from the employee's own highest-paid colleague in the same
--              job.
-- ------------------------------------------------------------

-- Every employee gets the SALARY and the BONUS of the highest-paid employee
-- with the same job (the row-value form SET (a, b) = (select)). EMPNO breaks
-- the tie between HENDERSON and SPENSER, so the subselect returns one row.
-- Afterwards, everybody with the same job has the same salary and bonus.

SELECT EMPNO, LASTNAME, JOB, SALARY, BONUS FROM PRACTICE.EMPLOYEE ORDER BY JOB, SALARY DESC, EMPNO;

UPDATE PRACTICE.EMPLOYEE E SET (SALARY, BONUS) = (SELECT E2.SALARY, E2.BONUS FROM PRACTICE.EMPLOYEE E2 WHERE E2.JOB = E.JOB ORDER BY E2.SALARY DESC, E2.EMPNO FETCH FIRST 1 ROW ONLY);

SELECT EMPNO, LASTNAME, JOB, SALARY, BONUS FROM PRACTICE.EMPLOYEE ORDER BY JOB, SALARY DESC, EMPNO;




-- ------------------------------------------------------------
-- UPDATE EXERCISE 18. Set BUDGET of each project to the sum of the salaries
--              of employees assigned to it, multiplied by hours worked
--              divided by 2000 (correlated subselect with join).
-- ------------------------------------------------------------

-- Budget = sum over the employees of the project of SALARY x HOURS / 2000.
-- The detail query shows each term of the sum, to check the result by hand.
-- A project with no employees would get NULL; here all 7 have employees.

SELECT PROJNO, PROJNAME, BUDGET FROM PRACTICE.PROJECT ORDER BY PROJNO;

SELECT EP.PROJNO, E.LASTNAME, E.SALARY, EP.HOURS, ROUND(E.SALARY * EP.HOURS / 2000, 2) AS PART FROM PRACTICE.EMP_PROJ EP JOIN PRACTICE.EMPLOYEE E ON E.EMPNO = EP.EMPNO ORDER BY EP.PROJNO, E.EMPNO;

UPDATE PRACTICE.PROJECT P SET BUDGET = (SELECT ROUND(SUM(E.SALARY * EP.HOURS / 2000), 2) FROM PRACTICE.EMP_PROJ EP JOIN PRACTICE.EMPLOYEE E ON E.EMPNO = EP.EMPNO WHERE EP.PROJNO = P.PROJNO);

SELECT PROJNO, PROJNAME, BUDGET FROM PRACTICE.PROJECT ORDER BY PROJNO;
