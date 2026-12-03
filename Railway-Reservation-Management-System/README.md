# Railway Reservation & Operations Management Database

An Oracle SQL/PL-SQL based DBMS project for managing railway reservation and operations.
The project was developed and executed using SQL*Plus.

## Technologies

- Oracle Database
- SQL
- PL/SQL
- SQL*Plus

## Database Modules

The database contains 12 tables:

1. APP_USER
2. EMPLOYEE
3. PASSENGER
4. PASSENGER_PHONE
5. STATION
6. TRAIN
7. TRAIN_ROUTE
8. COACH
9. SEAT_ALLOCATION
10. RESERVATION
11. PAYMENT
12. TRAIN_SCHEDULE

## SQL / PL-SQL Concepts Demonstrated

- DML using SQL operators
- UNION, INTERSECT and MINUS
- SQL aggregate functions
- INNER JOIN and OUTER JOIN
- GROUP BY and HAVING
- Nested queries
- Correlated queries
- Cursors
- User-defined functions
- Triggers

## Project Structure

```text
Railway-Reservation-Management-System/
├── README.md
├── run_all.sql
├── sql/
│   ├── 01_create_tables.sql
│   ├── 02_insert_data.sql
│   ├── 03_dml_queries.sql
│   ├── 04_set_operators_and_sql_functions.sql
│   ├── 05_join_queries.sql
│   ├── 06_group_by_having.sql
│   ├── 07_nested_queries.sql
│   ├── 08_correlated_queries.sql
│   ├── 09_cursors.sql
│   ├── 10_functions.sql
│   └── 11_triggers.sql
└── report/
    └── DBMS_Project_Report.pdf
```

## How to Run in SQL*Plus

1. Create/connect to an Oracle user/schema.
2. Open SQL*Plus.
3. Navigate to the project folder, or use the full path to `run_all.sql`.
4. Run:

```sql
@run_all.sql
```

For the cursor section, `SET SERVEROUTPUT ON` is already included.

### Important

The DML script changes the database state, so it is intended to be run once on the freshly populated database.
The trigger test statements intentionally produce Oracle errors because they demonstrate that invalid values are rejected.

## Source / Report

The `report/DBMS_Project_Report.pdf` file contains the original project documentation and SQL*Plus execution screenshots.

For public GitHub use, the demo email/password values in `02_insert_data.sql` have been sanitized rather than publishing credential-like values from the submitted report.
