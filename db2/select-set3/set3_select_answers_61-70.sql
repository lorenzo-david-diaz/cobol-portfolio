-- ============================================================
-- set3_select_answers_61-70.sql  (select-update-100-24)
-- My answers to the SELECT exercises.
-- Level 7: Joins (exercises 61-70)
--
-- Run with:    db2 connect to PRACTDB
--              db2 -tvf set3_select_answers_61-70.sql
-- Save the output for GitHub:
--              db2 -tvf set3_select_answers_61-70.sql -z set3_select_output_61-70.txt
-- ============================================================

SET SCHEMA PRACTICE;

-- ------------------------------------------------------------
-- EXERCISE 61. List each employee with the name of their department (INNER
--              JOIN).
-- ------------------------------------------------------------

SELECT E.EMPNO, E.FIRSTNME, E.LASTNAME, D.DEPTNAME FROM   PRACTICE.EMPLOYEE E INNER JOIN PRACTICE.DEPARTMENT D        ON E.WORKDEPT = D.DEPTNO;

-- ------------------------------------------------------------
-- EXERCISE 62. List each department with its manager's first and last name.
-- ------------------------------------------------------------

SELECT D.DEPTNO, D.DEPTNAME, E.FIRSTNME, E.LASTNAME FROM   PRACTICE.DEPARTMENT D LEFT JOIN PRACTICE.EMPLOYEE E       ON D.MGRNO = E.EMPNO  ORDER BY D.DEPTNO;

-- ------------------------------------------------------------
-- EXERCISE 63. List all departments, including those with no employees (LEFT
--              OUTER JOIN).
-- ------------------------------------------------------------

 SELECT D.DEPTNO, D.DEPTNAME, E.EMPNO, E.LASTNAME FROM PRACTICE.DEPARTMENT D LEFT OUTER JOIN PRACTICE.EMPLOYEE E ON D.DEPTNO = E.WORKDEPT ORDER BY D.DEPTNO, E.EMPNO;

-- ------------------------------------------------------------
-- EXERCISE 64. List employees who work on no project (LEFT JOIN with EMP_PROJ
--              and a NULL test).
-- ------------------------------------------------------------

SELECT E.EMPNO, E.FIRSTNME, E.LASTNAME FROM PRACTICE.EMPLOYEE E LEFT JOIN PRACTICE.EMP_PROJ EP ON E.EMPNO = EP.EMPNO WHERE  EP.EMPNO IS NULL;

-- ------------------------------------------------------------
-- EXERCISE 65. List each project with the name and last name of its
--              responsible employee.
-- ------------------------------------------------------------

SELECT P.PROJNO, P.PROJNAME, E.FIRSTNME, E.LASTNAME FROM PRACTICE.PROJECT P LEFT JOIN PRACTICE.EMPLOYEE E ON P.RESPEMP = E.EMPNO ORDER BY P.PROJNO;

-- ------------------------------------------------------------
-- EXERCISE 66. List employee last names with the project names they work on
--              (three-table join: EMPLOYEE, EMP_PROJ, PROJECT).
-- ------------------------------------------------------------

 SELECT e.lastname, p.projname FROM  practice.employee e JOIN  practice.emp_proj ep ON ep.empno = e.empno JOIN   practice.project  p  ON p.projno = ep.projno ORDER BY e.lastname, p.projname;

-- ------------------------------------------------------------
-- EXERCISE 67. Show the total hours worked per employee across all projects,
--              including the last name.
-- ------------------------------------------------------------

  SELECT e.lastname,  SUM(ep.hours) AS total_hours FROM practice.employee e JOIN   practice.emp_proj ep ON ep.empno = e.empno GROUP BY e.empno, e.lastname ORDER BY e.lastname;

-- ------------------------------------------------------------
-- EXERCISE 68. Show the number of employees in each department, displaying
--              DEPTNAME and including departments with 0 employees.
-- ------------------------------------------------------------


SELECT d.deptname, COUNT(e.empno) AS num_employees FROM practice.department d LEFT JOIN practice.employee e ON e.workdept = d.deptno GROUP BY d.deptno, d.deptname  ORDER BY d.deptname;

-- ------------------------------------------------------------
-- EXERCISE 69. List pairs of employees working in the same department (self
--              join, avoid duplicate and mirrored pairs).
-- ------------------------------------------------------------


SELECT e1.lastname AS employee1, e2.lastname AS employee2, e1.workdept FROM practice.employee e1 JOIN practice.employee e2 ON e2.workdept = e1.workdept AND e1.empno < e2.empno ORDER BY e1.workdept, e1.lastname, e2.lastname;

-- ------------------------------------------------------------
-- EXERCISE 70. List employees who earn more than their department's manager
--              (self join through DEPARTMENT.MGRNO).
-- ------------------------------------------------------------


 SELECT e.lastname AS employee, e.salary AS employee_salary, m.lastname AS manager, m.salary AS manager_salary, d.deptname FROM practice.employee e JOIN   practice.department d ON d.deptno = e.workdept JOIN practice.employee m  ON m.empno  = d.mgrno WHERE  e.salary > m.salary ORDER BY d.deptname, e.lastname;