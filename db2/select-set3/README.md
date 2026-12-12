# Db2 SELECT and UPDATE Exercises - Set 3

One hundred SELECT exercises in ten groups, from a plain `SELECT *` up to
window functions, recursive CTEs and `ROLLUP`, followed by 24 UPDATE exercises
in four groups, from changing one salary up to `MERGE`, cursors and
transactions. Run on **IBM Db2 LUW 12.1** (Community Edition, Windows).

This set builds on [Set 1](../select-set1/) (single-table SELECT) and
[Set 2](../select-set2/) (aggregates, joins, subqueries). It uses a larger
practice database with six related tables, and it ends with the analytic
queries and the data changes used in reporting and maintenance work.

## Files

Each group of exercises has two files, a script and its output:

| File | Description |
|---|---|
| `set3_select_answers_N-M.sql` | The answers for SELECT exercises N to M, as one Db2 CLP script |
| `set3_select_output_N-M.txt` | The complete output of that script, as produced by Db2 |
| `set3_update_answers_N-M.sql` | The answers for UPDATE exercises N to M |
| `set3_update_output_N-M.txt` | The complete output of that script |

The SELECT groups are 1-10, 11-20, 21-30, 31-40, 41-50, 51-60, 61-70, 71-80,
81-90 and 91-100. The UPDATE groups are 1-6, 7-12, 13-18 and 19-24.

## The practice data

Database `PRACTDB`, schema `PRACTICE`:

| Table | Rows | Contents |
|---|---|---|
| `EMPLOYEE` | 20 | EMPNO, FIRSTNME, LASTNAME, WORKDEPT, HIREDATE, JOB, EDLEVEL, SEX, BIRTHDATE, SALARY, BONUS, COMM, REPORTS_TO |
| `DEPARTMENT` | 6 | DEPTNO, DEPTNAME, MGRNO, LOCATION |
| `PROJECT` | 7 | PROJNO, PROJNAME, DEPTNO, RESPEMP, STARTDATE, ENDDATE, BUDGET |
| `EMP_PROJ` | 18 | EMPNO, PROJNO, HOURS, EMSTDATE, EMENDDATE (links employees to projects) |
| `SALES` | 20 | SALE_ID, SALES_DATE, EMPNO, REGION, AMOUNT (2025 and 2026, four regions) |
| `NEW_SALARY` | 3 | EMPNO, NEW_SAL (staging table for the `MERGE` exercise) |

The data includes some deliberate traps:

- one department (F22, BRANCH OFFICE) with **no employees** and no manager
- five employees who work on **no project**
- `BONUS` and `COMM` are NULL for many employees
- two employees tie for the salary at 89,750, which shows how ties behave in
  `RANK`, `DENSE_RANK`, `NTILE` and "highest paid" queries
- the only project of department A00 has the highest budget, so an `ANY`
  comparison against it correctly returns no rows
- `NEW_SALARY` has a row (000999) for an employee that does not exist, to show
  that a `MERGE` without a `WHEN NOT MATCHED` branch inserts nothing
- eight foreign keys, so a change to a missing parent value is refused

## How to run the SELECT scripts

First create the practice tables with the scripts in
[`../select-update-100-24/`](../select-update-100-24/): table creation, data
load and constraints, then `verification.sql` to confirm the starting state.

Then, from a Db2 Command Window, in this folder:

```
db2 connect to PRACTDB
db2 -tvf set3_select_answers_61-70.sql -z set3_select_output_61-70.txt
```

`-t` ends statements at `;`, `-v` echoes each statement, `-f` reads them from
the file, and `-z` writes the output to a file.

**Delete the old output file before running a script again.** `-z` appends to
an existing file, so a second run leaves two copies in it.

## How to run the UPDATE scripts

UPDATE scripts change the data, so every group starts from the original data.
`select-update-100-24` has `backup_data.sql` (copies the six tables into
`*_BAK` tables, run once), `restore_data.sql` (puts the original rows back) and
`verification.sql` (checks row counts, the data traps and a few values the
exercises change). For each group, in a Db2 Command Window:

```
cd ..\select-update-100-24
db2 -tvf restore_data.sql
db2 -tvf verification.sql
cd ..\select-set3
db2 -tvf set3_update_answers_1-6.sql -z set3_update_output_1-6.txt
```

Every line of `verification.sql` must show ACTUAL equal to EXPECTED before the
group is run. The last group uses a different command, because its cursor
block contains semicolons and its last exercise needs autocommit off:

```
db2 +c -td@ -vf set3_update_answers_19-24.sql -z set3_update_output_19-24.txt
```

Each UPDATE has a `SELECT` before and after it, because Db2 only prints
"completed successfully" for an UPDATE. The output therefore shows exactly
which rows changed.

## The ten SELECT groups

| Group | Level | Topic | Queries |
|---|---|---|---|
| 1-10 | 1 | Basic retrieval: columns, `DISTINCT`, aliases, `FETCH FIRST`, `SYSIBM.SYSDUMMY1` | 10 |
| 11-20 | 2 | Filtering with `WHERE`: comparisons, `AND`/`OR`, `IN`, `BETWEEN`, `<>` | 10 |
| 21-30 | 3 | Sorting, NULLs and `LIKE` | 10 |
| 31-40 | 4 | Expressions and scalar functions: concatenation, `COALESCE`, string and date functions, `ROUND` | 10 |
| 41-50 | 5 | Aggregates: `COUNT`, `SUM`, `AVG`, `MIN`, `MAX` | 10 |
| 51-60 | 6 | `GROUP BY`, `HAVING` and `CASE` | 10 |
| 61-70 | 7 | Joins: inner, outer, three-table, self-join | 10 |
| 71-80 | 8 | Subqueries: scalar, `IN`, `EXISTS`, `ALL`, `ANY`, correlated | 12 |
| 81-90 | 9 | Set operations, derived tables and CTEs: `UNION`, `INTERSECT`, `EXCEPT`, `WITH` | 10 |
| 91-100 | 10 | Advanced analytics: window functions, recursive CTEs, `ROLLUP`, `LISTAGG` | 12 |

Exercise 76 has two queries (`NOT IN` and `NOT EXISTS`), exercise 80 has an
extra demonstration query, and exercises 98 and 100 each have two parts.

## The four UPDATE groups

| Group | Level | Topic |
|---|---|---|
| 1-6 | 1 | Simple updates: one row, one department, every row, `IS NULL`, two columns in one statement |
| 7-12 | 2 | Conditions and expressions: `AND`, `COALESCE`, `UPPER`, `CURRENT DATE + 30 DAYS`, `IN` |
| 13-18 | 3 | `CASE`, correlated subselects, row-value `SET (a, b) = (select)`, a foreign key violation |
| 19-24 | 4 | `NOT EXISTS`, `MERGE`, `FINAL TABLE` and `OLD TABLE`, a cursor with `WHERE CURRENT OF`, a transaction with `ROLLBACK` |

What each group shows beyond the syntax:

- **1-6**: exercises 2 and 6 change little or nothing, because THOMPSON is
  already a MANAGER and department A00 is already named HEADQUARTERS. The
  before/after `SELECT`s show that.
- **7-12**: a `NULL` bonus plus 500 is still `NULL`, so exercise 8 uses
  `COALESCE`. Exercise 9 changes nothing, because every last name is already
  upper case.
- **13-18**: exercise 16 sets `WORKDEPT` to a department that does not exist.
  The first `UPDATE` fails with `SQL0530N` and changes nothing. The script
  then creates the department and repeats the statement.
- **19-24**: `MERGE` leaves employee 000999 out, since it has no match. The
  cursor loop compares each salary with an average that is calculated once
  before the loop. The last exercise raises 14 salaries in one transaction,
  verifies them, and rolls them back. Its script also explains what readers
  with the isolation levels UR, CS, RS and RR would see in the meantime.

## Notes

- **Decimal comma and date format**: the output shows `152750,00` and
  `15/01/2025` because Db2 follows the Windows regional settings. The data and
  the SQL use the standard formats.
- **NULL handling** runs through the whole set: `COUNT(*)` vs `COUNT(column)`,
  `IS NULL`, `LEFT JOIN ... IS NULL` to find missing rows, and the NULL risk
  of `NOT IN` (explained in the script for exercise 76).
- **Rounding**: `AVG` on a decimal column can cut the result before `ROUND`
  sees it. Exercise 96 casts the value to `DECIMAL(15,2)` first, so
  35516.666... shows as 35516.67 and not 35516.66.
- **Recursive CTEs**: Db2 does not accept an explicit `JOIN ... ON` in the
  recursive part (error `SQL0345N`), so exercise 99 joins with a comma and
  `WHERE`. Exercises 98 and 99 print warning `SQL0347W` ("may contain an
  infinite loop"). It is only a warning, and the results are correct.
- **Date-dependent output**: exercise 98 lists the days of the *current*
  month, the age calculation in group 31-40 uses the current date, and UPDATE
  exercise 10 sets the end dates to the run date plus 30 days. Those outputs
  change when the scripts are run on another day.
- **Typing SQL in the Windows prompt**: a `>` in the statement is taken as
  "redirect the output to a file" and cuts the statement short. Put the whole
  statement in double quotes, or run it from a script file.
- **Checking the results**: after each run I checked the output file for
  exactly one run of the script, one `record(s) selected` line per query, no
  unexpected `SQLxxxxN` errors, and values that agree with the data (for
  example, 4 + 16 = 20 in the `INTERSECT` and `EXCEPT` pair of exercises 83 and
  84). An output is only valid if the run started from the original data, so
  every UPDATE group was preceded by a restore and a verification. Two runs
  that started from data an earlier group had already changed were thrown away
  and repeated.

## Related work

- [`../select-set1`](../select-set1/) - single-table SELECT, with the first practice database
- [`../select-set2`](../select-set2/) - aggregates, joins and subqueries
- [`../select-update-100-24`](../select-update-100-24/) - setup, backup, restore and verification scripts for the PRACTICE database

---

*Claude (Anthropic's AI assistant) helped me draft and review the queries,
especially for exercises 61 to 100 and for the UPDATE groups. I ran every
script myself and checked each output file before committing it.*

— Lorenzo David Diaz
