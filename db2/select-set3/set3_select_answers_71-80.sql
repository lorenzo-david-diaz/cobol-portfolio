-- ============================================================
-- set3_select_answers_71-80.sql  (select-update-100-24)
-- My answers to the SELECT exercises.
-- Level 8: Subqueries (exercises 71-80)
--
-- Run with:    db2 connect to PRACTDB
--              db2 -tvf set3_select_answers_71-80.sql
-- Save the output for GitHub:
--              db2 -tvf set3_select_answers_71-80.sql -z set3_select_output_71-80.txt
-- ============================================================

SET SCHEMA PRACTICE;

-- ------------------------------------------------------------
-- EXERCISE 71. List employees whose salary is above the company average
--              (scalar subquery).
-- ------------------------------------------------------------

SELECT EMPNO, LASTNAME, SALARY FROM PRACTICE.EMPLOYEE WHERE SALARY > (SELECT AVG(SALARY) FROM PRACTICE.EMPLOYEE) ORDER BY SALARY DESC;

-- ------------------------------------------------------------
-- EXERCISE 72. List employees who earn the maximum salary in the company.
-- ------------------------------------------------------------

SELECT EMPNO, LASTNAME, SALARY FROM PRACTICE.EMPLOYEE WHERE SALARY = (SELECT MAX(SALARY) FROM PRACTICE.EMPLOYEE);

-- ------------------------------------------------------------
-- EXERCISE 73. List employees working in a department located in 'NEW YORK'
--              (IN with subquery).
-- ------------------------------------------------------------

SELECT EMPNO, LASTNAME, WORKDEPT FROM PRACTICE.EMPLOYEE WHERE WORKDEPT IN (SELECT DEPTNO FROM PRACTICE.DEPARTMENT WHERE LOCATION = 'NEW YORK') ORDER BY WORKDEPT, LASTNAME;

-- ------------------------------------------------------------
-- EXERCISE 74. List departments that have at least one employee (EXISTS).
-- ------------------------------------------------------------

SELECT D.DEPTNO, D.DEPTNAME FROM PRACTICE.DEPARTMENT D WHERE EXISTS (SELECT 1 FROM PRACTICE.EMPLOYEE E WHERE E.WORKDEPT = D.DEPTNO) ORDER BY D.DEPTNO;

-- ------------------------------------------------------------
-- EXERCISE 75. List departments that have no employees (NOT EXISTS).
-- ------------------------------------------------------------

SELECT D.DEPTNO, D.DEPTNAME FROM PRACTICE.DEPARTMENT D WHERE NOT EXISTS (SELECT 1 FROM PRACTICE.EMPLOYEE E WHERE E.WORKDEPT = D.DEPTNO) ORDER BY D.DEPTNO;

-- ------------------------------------------------------------
-- EXERCISE 76. List employees who are not assigned to any project (NOT IN,
--              and then rewrite with NOT EXISTS; explain the NULL risk of NOT
--              IN).
-- ------------------------------------------------------------
-- NULL risk: if the subquery returns even one NULL, then NOT IN returns no
-- rows at all, because x NOT IN (a, NULL) is UNKNOWN, never TRUE.
-- Here EMP_PROJ.EMPNO is declared NOT NULL, so the NOT IN version is safe,
-- but NOT EXISTS is the safer habit because it ignores NULLs.

SELECT EMPNO, LASTNAME FROM PRACTICE.EMPLOYEE WHERE EMPNO NOT IN (SELECT EMPNO FROM PRACTICE.EMP_PROJ) ORDER BY EMPNO;

SELECT E.EMPNO, E.LASTNAME FROM PRACTICE.EMPLOYEE E WHERE NOT EXISTS (SELECT 1 FROM PRACTICE.EMP_PROJ EP WHERE EP.EMPNO = E.EMPNO) ORDER BY E.EMPNO;

-- ------------------------------------------------------------
-- EXERCISE 77. List employees earning more than the average salary of their
--              own department (correlated subquery).
-- ------------------------------------------------------------

SELECT E.EMPNO, E.LASTNAME, E.WORKDEPT, E.SALARY FROM PRACTICE.EMPLOYEE E WHERE E.SALARY > (SELECT AVG(E2.SALARY) FROM PRACTICE.EMPLOYEE E2 WHERE E2.WORKDEPT = E.WORKDEPT) ORDER BY E.WORKDEPT, E.SALARY DESC;

-- ------------------------------------------------------------
-- EXERCISE 78. List each employee together with the number of projects they
--              work on, using a scalar subquery in the SELECT list.
-- ------------------------------------------------------------

SELECT E.EMPNO, E.LASTNAME, (SELECT COUNT(*) FROM PRACTICE.EMP_PROJ EP WHERE EP.EMPNO = E.EMPNO) AS NUM_PROJECTS FROM PRACTICE.EMPLOYEE E ORDER BY E.EMPNO;

-- ------------------------------------------------------------
-- EXERCISE 79. List employees whose salary is higher than ALL salaries of
--              department 'D21' (ALL).
-- ------------------------------------------------------------

SELECT EMPNO, LASTNAME, SALARY FROM PRACTICE.EMPLOYEE WHERE SALARY > ALL (SELECT SALARY FROM PRACTICE.EMPLOYEE WHERE WORKDEPT = 'D21') ORDER BY SALARY DESC;

-- ------------------------------------------------------------
-- EXERCISE 80. List projects whose budget is higher than ANY project budget
--              of department 'A00' (ANY or SOME).
-- ------------------------------------------------------------

-- Department A00 has a single project (AD1000, budget 500000), the highest
-- budget of all. "> ANY" means greater than at least one value, so here it
-- means greater than 500000: no project qualifies and 0 rows is correct.

SELECT PROJNO, PROJNAME, BUDGET FROM PRACTICE.PROJECT WHERE BUDGET > ANY (SELECT BUDGET FROM PRACTICE.PROJECT WHERE DEPTNO = 'A00') ORDER BY BUDGET DESC;

-- Demonstration with department D11 (budgets 350000 and 120000): "> ANY" means
-- greater than the smallest of them, 120000, so 4 projects qualify.

SELECT PROJNO, PROJNAME, BUDGET FROM PRACTICE.PROJECT WHERE BUDGET > ANY (SELECT BUDGET FROM PRACTICE.PROJECT WHERE DEPTNO = 'D11') ORDER BY BUDGET DESC;
