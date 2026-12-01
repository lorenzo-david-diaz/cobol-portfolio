# Db2 SELECT and UPDATE Exercises - Set 3

One hundred SELECT exercises (from the simplest to the most complex) and 24 UPDATE exercises, run on IBM Db2 for Linux, UNIX and Windows 12.1 against a six-table company database in schema `PRACTICE`.

> Status: all scripts are tested (Db2 12.1.5.0, Windows). The exercise and answer files are added as each level is completed.

## Where this set fits

This is the third exercise set in the `db2` folder. The earlier sets use a different pair of tables.

| Set | Exercises | Tables | Topics |
|---|---|---|---|
| [Set 1](../select-set1/) | 15 | `DEPT`, `EMP` | Single-table SELECT queries |
| [Set 2](../select-set2/) | 17 | `DEPT`, `EMP` | Aggregate functions, GROUP BY, HAVING, joins and subqueries |
| **Set 3 (this folder)** | 100 SELECT + 24 UPDATE | `DEPARTMENT`, `EMPLOYEE`, `PROJECT`, `EMP_PROJ`, `SALES`, `NEW_SALARY` | SELECT from basic filters up to window functions and recursive queries, then UPDATE, MERGE and cursors |

If you are new to Db2, work through Set 1 and Set 2 first. This set repeats those topics on a larger model and then goes further.

## Same database, different tables

All three sets run in the same database (`PRACTDB`) and the same schema (`PRACTICE`).

- Sets 1 and 2 use `DEPT` and `EMP`. This set uses `DEPARTMENT`, `EMPLOYEE` and four more tables. The names do not overlap, so everything can live in the schema at the same time.
- Either set can be installed first. Both setup scripts start with `CREATE SCHEMA PRACTICE`, which fails harmlessly with `SQL0601N` when the schema already exists, and neither script drops anything.
- No script in this folder reads, changes or drops `DEPT` or `EMP`. The backup, restore and cleanup scripts only touch the six tables of this set and their `*_BAK` copies.
- Do not mix them up: `EMP` has `EMP_ID`, `FIRST_NAME`, `DEPT_ID` and so on, while `EMPLOYEE` has `EMPNO`, `FIRSTNME`, `WORKDEPT` and so on.
- Always write the schema (`PRACTICE.EMPLOYEE`) or run `SET SCHEMA PRACTICE` first.

## Requirements

- IBM Db2 LUW (tested on Db2 12.1.5.0, Windows)
- A database you can create tables in (tested with `PRACTDB`)
- Db2 Command Window (`db2cmd`) or any Db2 CLP session

## Schema

Schema `PRACTICE`, six tables for this set:

| Table | Content |
|---|---|
| `DEPARTMENT` | 6 departments, manager, location (one department has no employees) |
| `EMPLOYEE` | 20 employees with salary, bonus, commission and a `REPORTS_TO` hierarchy |
| `PROJECT` | 7 projects with budget and dates |
| `EMP_PROJ` | 18 project assignments with hours |
| `SALES` | 20 sales records across four regions, 2025-2026 |
| `NEW_SALARY` | Staging table for the MERGE exercise |

The data is deliberately uneven (an empty department, five employees without a project, NULL bonus and commission, a salary tie, a manager hierarchy) so that joins, subqueries, window functions, recursive queries and UPDATE exercises return meaningful results.

## How to run

Connect to your database, then run the scripts from this folder in this order:

```
db2 connect to PRACTDB
db2 -tvf script_to_create_tables.sql
db2 -tvf load_data.sql
db2 -tvf constraints.sql
db2 -tvf verification.sql
```

`verification.sql` prints `ACTUAL` and `EXPECTED` side by side: they should match on every row.

## Before the UPDATE exercises

Take a backup once, with the database in its original state:

```
db2 -tvf backup_data.sql
```

After experimenting, return to the original data with:

```
db2 -tvf restore_data.sql
db2 -tvf verification.sql
```

## Starting over from scratch

```
db2 -tvf drop_practice_tables.sql
```

Then run the four scripts of "How to run" again. The scripts are not re-runnable on their own: a second run fails with `SQL0601N` (table exists) or `SQL0803N` (duplicate key).

## Files

| File | Purpose |
|---|---|
| `script_to_create_tables.sql` | Creates the schema and the six tables |
| `load_data.sql` | Loads the sample data (run before the constraints) |
| `constraints.sql` | Adds 8 foreign keys and 3 indexes (always after the data) |
| `verification.sql` | Compares row counts and data shape with the expected values |
| `backup_data.sql` | Copies the six tables to `*_BAK` tables |
| `restore_data.sql` | Restores the six tables from the `*_BAK` copies |
| `drop_practice_tables.sql` | Drops the exercise tables and backups (not the schema) |
| `setup_output.txt` | Complete output of running the setup scripts, as produced by Db2 |

Coming next, following the pattern of Sets 1 and 2: the SELECT and UPDATE answers as Db2 CLP scripts, and the complete output of running them.

## Exercise levels

**SELECT (100):** basic retrieval, WHERE filters, sorting and LIKE, scalar functions, aggregates, GROUP BY and CASE, joins, subqueries, set operations and CTEs, window functions and recursive queries.

**UPDATE (24):** simple updates, conditions and expressions, CASE and subselects, then MERGE, data-change table references and cursors.

## Notes

- With the foreign keys in place, an UPDATE or INSERT that points to a missing department, employee or project fails with `SQL0530N`.
- `load_data.sql` only works before `constraints.sql`. To reload data after the keys exist, use `restore_data.sql`.
- Never comment out `SET SCHEMA PRACTICE`: without it the scripts work on your default schema instead.
- The older `EMP` table and this set's `EMPLOYEE` table each have a foreign key named `FK_EMP_DEPT`. The same constraint name is allowed on different tables; when you query the catalog, filter by table name.
