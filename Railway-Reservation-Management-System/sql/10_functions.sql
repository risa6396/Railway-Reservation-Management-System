-- Functions

-- 1. Write a function to find the number of reservations made by a passenger.
CREATE OR REPLACE FUNCTION get_res_count(p_pass_id NUMBER)
RETURN NUMBER IS v_count NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_count FROM reservation WHERE pass_id=p_pass_id;
    RETURN v_count;
END;
/

SELECT get_res_count(101) FROM dual;

-- 2. Write a function to find the number of seats allocated to a coach.
CREATE OR REPLACE FUNCTION get_seat_count(p_coach_id NUMBER)
RETURN NUMBER IS v_count NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_count FROM seat_allocation WHERE coach_id=p_coach_id;
    RETURN v_count;
END;
/

SELECT get_seat_count(301) FROM dual;

-- 3. Write a function to find the salary of an employee using employee code.
CREATE OR REPLACE FUNCTION get_emp_salary(p_emp_code VARCHAR)
RETURN NUMBER IS v_salary NUMBER;
BEGIN
    SELECT salary INTO v_salary FROM employee WHERE emp_code=p_emp_code;
    RETURN v_salary;
END;
/

SELECT get_emp_salary('emp001') FROM dual;
