-- Nested Queries

-- 1. Display the first and last names of passengers who have made at least one reservation.
SELECT first_name,last_name FROM passenger
WHERE user_id IN(SELECT pass_id FROM reservation);

-- 2. Display reservations whose fare is greater than the average fare of all reservations.
SELECT res_id,pass_id,fare FROM reservation
WHERE fare>(SELECT AVG(fare) FROM reservation);

-- 3. Display employees whose salary is greater than the average salary of all employees.
SELECT emp_code,emp_name,salary FROM employee
WHERE salary>(SELECT AVG(salary) FROM employee);

-- 4. Display trains that have at least one coach.
SELECT train_id,train_name FROM train
WHERE train_id IN(SELECT train_id FROM coach);

-- 5. Display reservations for which a payment has been made.
SELECT res_id,pass_id,fare FROM reservation
WHERE res_id IN(SELECT res_id FROM payment);

-- 6. Display coaches that have at least one seat allocation.
SELECT coach_id,coach_no FROM coach
WHERE coach_id IN(SELECT coach_id FROM seat_allocation);
