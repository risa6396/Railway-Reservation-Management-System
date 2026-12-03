-- Triggers

-- 1. Create a trigger to prevent a journey date earlier than the booking date.
CREATE OR REPLACE TRIGGER trg_chk_journey_date
BEFORE INSERT OR UPDATE ON reservation
FOR EACH ROW
BEGIN
    IF :NEW.journey_date < :NEW.booking_date THEN
        RAISE_APPLICATION_ERROR(-20001,'Journey date cannot be before booking date');
    END IF;
END;
/

-- Test: this statement should be rejected by the trigger.
UPDATE reservation SET journey_date=booking_date-1
WHERE res_id=(SELECT MIN(res_id) FROM reservation);

-- 2. Create a trigger to prevent a negative reservation fare.
CREATE OR REPLACE TRIGGER trg_chk_res_fare
BEFORE INSERT OR UPDATE ON reservation
FOR EACH ROW
BEGIN
    IF :NEW.fare < 0 THEN
        RAISE_APPLICATION_ERROR(-20002,'Fare cannot be negative');
    END IF;
END;
/

-- Test: this statement should be rejected by the trigger.
UPDATE reservation SET fare=-1200 WHERE res_id=401;

-- 3. Create a trigger to prevent a negative employee salary.
CREATE OR REPLACE TRIGGER trg_chk_emp_salary
BEFORE INSERT OR UPDATE ON employee
FOR EACH ROW
BEGIN
    IF :NEW.salary < 0 THEN
        RAISE_APPLICATION_ERROR(-20003,'Salary cannot be negative');
    END IF;
END;
/

-- The report first used emp_id (invalid for this schema), then used emp_code successfully.
-- Test: this statement should be rejected by the trigger.
UPDATE employee SET salary=-50000 WHERE emp_code='emp001';
