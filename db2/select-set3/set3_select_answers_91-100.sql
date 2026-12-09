-- ============================================================
-- set3_select_answers_91-100.sql  (select-update-100-24)
-- My answers to the SELECT exercises.
-- Level 10: Advanced analytics (exercises 91-100)
--
-- Run with:    db2 connect to PRACTDB
--              db2 -tvf set3_select_answers_91-100.sql
-- Save the output for GitHub:
--              db2 -tvf set3_select_answers_91-100.sql -z set3_select_output_91-100.txt
-- ============================================================

SET SCHEMA PRACTICE;

-- ------------------------------------------------------------
-- EXERCISE 91. Rank employees by salary using ROW_NUMBER() OVER (ORDER BY
--              SALARY DESC).
-- ------------------------------------------------------------
-- EMPNO is a tie-breaker so that equal salaries always get the same order.

SELECT ROW_NUMBER() OVER (ORDER BY SALARY DESC, EMPNO) AS RANKING, EMPNO, LASTNAME, SALARY FROM PRACTICE.EMPLOYEE ORDER BY RANKING;

-- ------------------------------------------------------------
-- EXERCISE 92. Rank employees by salary within each department using RANK()
--              and DENSE_RANK(); explain how they differ on ties.
-- ------------------------------------------------------------
-- On a tie, both functions give the same rank to the tied rows. The
-- difference is the next rank: RANK() skips numbers (1, 1, 3), while
-- DENSE_RANK() does not (1, 1, 2). In D11, HENDERSON and SPENSER tie at 89750:
-- STERN is RANK 3 but DENSE_RANK 2.

SELECT WORKDEPT, EMPNO, LASTNAME, SALARY, RANK() OVER (PARTITION BY WORKDEPT ORDER BY SALARY DESC) AS RANK_IN_DEPT, DENSE_RANK() OVER (PARTITION BY WORKDEPT ORDER BY SALARY DESC) AS DENSE_RANK_IN_DEPT FROM PRACTICE.EMPLOYEE ORDER BY WORKDEPT, RANK_IN_DEPT, EMPNO;

-- ------------------------------------------------------------
-- EXERCISE 93. Show the top 3 earners in every department (window function in
--              a CTE, then filter).
-- ------------------------------------------------------------
-- RANK() is used so that employees tied at the same salary are not cut off.

WITH RANKED AS (SELECT WORKDEPT, EMPNO, LASTNAME, SALARY, RANK() OVER (PARTITION BY WORKDEPT ORDER BY SALARY DESC) AS RANK_IN_DEPT FROM PRACTICE.EMPLOYEE) SELECT WORKDEPT, RANK_IN_DEPT, EMPNO, LASTNAME, SALARY FROM RANKED WHERE RANK_IN_DEPT <= 3 ORDER BY WORKDEPT, RANK_IN_DEPT, EMPNO;

-- ------------------------------------------------------------
-- EXERCISE 94. Show each sale with a running total of AMOUNT ordered by
--              SALES_DATE (SUM OVER with ROWS or RANGE).
-- ------------------------------------------------------------
-- ROWS makes the total grow one row at a time, even if two sales share a date.

SELECT SALE_ID, SALES_DATE, EMPNO, REGION, AMOUNT, SUM(AMOUNT) OVER (ORDER BY SALES_DATE, SALE_ID ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS RUNNING_TOTAL FROM PRACTICE.SALES ORDER BY SALES_DATE, SALE_ID;

-- ------------------------------------------------------------
-- EXERCISE 95. Show each sale together with the previous sale amount for the
--              same employee, using LAG, and the change between them.
-- ------------------------------------------------------------
-- The first sale of each employee has no previous one, so both columns are
-- NULL on that row.

SELECT EMPNO, SALE_ID, SALES_DATE, AMOUNT, LAG(AMOUNT) OVER (PARTITION BY EMPNO ORDER BY SALES_DATE, SALE_ID) AS PREVIOUS_AMOUNT, AMOUNT - LAG(AMOUNT) OVER (PARTITION BY EMPNO ORDER BY SALES_DATE, SALE_ID) AS CHANGE_AMOUNT FROM PRACTICE.SALES ORDER BY EMPNO, SALES_DATE, SALE_ID;

-- ------------------------------------------------------------
-- EXERCISE 96. Show a 3-month moving average of monthly sales (group by year
--              and month, then AVG OVER with a frame).
-- ------------------------------------------------------------
-- The frame is the current month and the two previous rows. Months with no
-- sales at all do not appear in the data, so the frame covers the previous
-- rows that exist, not necessarily consecutive calendar months.
-- MONTH_TOTAL is cast to DECIMAL(15,2) inside AVG so Db2 keeps all the decimals
-- before ROUND (otherwise 35516.666... would be cut to 35516.66, not .67).

WITH MONTHLY AS (SELECT YEAR(SALES_DATE) AS SALES_YEAR, MONTH(SALES_DATE) AS SALES_MONTH, SUM(AMOUNT) AS MONTH_TOTAL FROM PRACTICE.SALES GROUP BY YEAR(SALES_DATE), MONTH(SALES_DATE)) SELECT SALES_YEAR, SALES_MONTH, MONTH_TOTAL, DECIMAL(ROUND(AVG(DECIMAL(MONTH_TOTAL, 15, 2)) OVER (ORDER BY SALES_YEAR, SALES_MONTH ROWS BETWEEN 2 PRECEDING AND CURRENT ROW), 2), 12, 2) AS MOVING_AVG_3M FROM MONTHLY ORDER BY SALES_YEAR, SALES_MONTH;

-- ------------------------------------------------------------
-- EXERCISE 97. Using NTILE(4), split employees into salary quartiles and show
--              the minimum and maximum salary in each quartile.
-- ------------------------------------------------------------
-- 20 employees split into 4 groups of 5. HENDERSON and SPENSER tie at 89750
-- and fall on each side of the Q3/Q4 boundary, so that salary appears as the
-- maximum of quartile 3 and the minimum of quartile 4.

WITH QUARTILES AS (SELECT EMPNO, SALARY, NTILE(4) OVER (ORDER BY SALARY) AS QUARTILE FROM PRACTICE.EMPLOYEE) SELECT QUARTILE, COUNT(*) AS EMPLOYEES, MIN(SALARY) AS MIN_SALARY, MAX(SALARY) AS MAX_SALARY FROM QUARTILES GROUP BY QUARTILE ORDER BY QUARTILE;

-- ------------------------------------------------------------
-- EXERCISE 98. Using a recursive CTE, produce the numbers 1 to 20, and then
--              produce every date of the current month.
-- ------------------------------------------------------------

WITH NUMS (N) AS (SELECT 1 FROM SYSIBM.SYSDUMMY1 UNION ALL SELECT N + 1 FROM NUMS WHERE N < 20) SELECT N FROM NUMS;

-- Db2 may print warning SQL0347W (possible infinite loop) for this one. It is
-- only a warning: the WHERE condition stops the recursion at the last day.

WITH DAYS_OF_MONTH (D) AS (SELECT CURRENT DATE - (DAY(CURRENT DATE) - 1) DAYS FROM SYSIBM.SYSDUMMY1 UNION ALL SELECT D + 1 DAY FROM DAYS_OF_MONTH WHERE D + 1 DAY <= LAST_DAY(CURRENT DATE)) SELECT D AS MONTH_DATE FROM DAYS_OF_MONTH;

-- ------------------------------------------------------------
-- EXERCISE 99. Using a recursive CTE over a manager hierarchy (add a
--              REPORTS_TO column to EMPLOYEE if needed), list all direct and
--              indirect reports of one manager with their level in the
--              hierarchy.
-- ------------------------------------------------------------
-- EMPLOYEE already has the REPORTS_TO column, so nothing has to be added.
-- The manager used is 000010 (HAAS). Level 1 = direct reports, level 2 =
-- the people who report to them, and so on.
-- Db2 does not allow an explicit JOIN ... ON inside the recursive part of a
-- CTE (error SQL0345N), so the join is written with a comma and WHERE.

WITH REPORTS (EMPNO, LASTNAME, REPORTS_TO, LEVEL_NO) AS (SELECT EMPNO, LASTNAME, REPORTS_TO, 1 FROM PRACTICE.EMPLOYEE WHERE REPORTS_TO = '000010' UNION ALL SELECT E.EMPNO, E.LASTNAME, E.REPORTS_TO, R.LEVEL_NO + 1 FROM PRACTICE.EMPLOYEE E, REPORTS R WHERE E.REPORTS_TO = R.EMPNO) SELECT LEVEL_NO, EMPNO, LASTNAME, REPORTS_TO FROM REPORTS ORDER BY LEVEL_NO, EMPNO;

-- ------------------------------------------------------------
-- EXERCISE 100. Using GROUP BY ROLLUP (or CUBE) show sales totals by region
--               and year with subtotals per region and a grand total, and use
--               GROUPING() to label the subtotal rows; finally, add LISTAGG
--               to show the employees' last names that contributed to each
--               region.
-- ------------------------------------------------------------
-- GROUPING(x) is 1 on a row where x was rolled up (shown as NULL), and 0 on
-- a normal row. That is how the subtotal and grand total rows are labeled.

SELECT T.REGION, T.SALES_YEAR, T.TOTAL_SALES, CASE WHEN T.G_REGION = 1 THEN 'GRAND TOTAL' WHEN T.G_YEAR = 1 THEN 'REGION SUBTOTAL' ELSE 'DETAIL' END AS ROW_TYPE FROM (SELECT REGION, YEAR(SALES_DATE) AS SALES_YEAR, SUM(AMOUNT) AS TOTAL_SALES, GROUPING(REGION) AS G_REGION, GROUPING(YEAR(SALES_DATE)) AS G_YEAR FROM PRACTICE.SALES GROUP BY ROLLUP (REGION, YEAR(SALES_DATE))) AS T ORDER BY T.G_REGION, T.REGION, T.G_YEAR, T.SALES_YEAR;

-- LISTAGG: the distinct last names that sold in each region. The result is cast
-- to VARCHAR(100) because LISTAGG returns up to 4000 characters, which would
-- print a very wide empty column.

SELECT REGION, CAST(LISTAGG(LASTNAME, ', ') WITHIN GROUP (ORDER BY LASTNAME) AS VARCHAR(100)) AS EMPLOYEES FROM (SELECT DISTINCT S.REGION, E.LASTNAME FROM PRACTICE.SALES S JOIN PRACTICE.EMPLOYEE E ON E.EMPNO = S.EMPNO) AS T GROUP BY REGION ORDER BY REGION;
