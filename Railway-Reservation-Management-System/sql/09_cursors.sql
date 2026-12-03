-- Cursors
SET SERVEROUTPUT ON;

-- 1. Write a cursor to display the ID, first name, and last name of all passengers.
DECLARE
    CURSOR c IS SELECT user_id,first_name,last_name FROM passenger;
BEGIN
    FOR rec IN c LOOP
        DBMS_OUTPUT.PUT_LINE(rec.user_id||'-'||rec.first_name||' '||rec.last_name);
    END LOOP;
END;
/

-- 2. Write a cursor to display employee code, employee name, and designation.
DECLARE
    CURSOR c IS SELECT emp_code,emp_name,designation FROM employee;
BEGIN
    FOR rec IN c LOOP
        DBMS_OUTPUT.PUT_LINE(rec.emp_code||'-'||rec.emp_name||'-'||rec.designation);
    END LOOP;
END;
/

-- 3. Write a cursor to display train ID, train number, and train name.
DECLARE
    CURSOR c IS SELECT train_id,train_no,train_name FROM train;
BEGIN
    FOR rec IN c LOOP
        DBMS_OUTPUT.PUT_LINE(rec.train_id||'-'||rec.train_no||'-'||rec.train_name);
    END LOOP;
END;
/
