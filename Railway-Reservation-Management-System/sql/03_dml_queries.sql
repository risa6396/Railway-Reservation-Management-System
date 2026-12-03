-- DML Queries using SQL operators

-- 1. Increase the fare of all reservations whose fare is between 700 and 800 by 50.
UPDATE reservation SET fare=fare+50 WHERE fare BETWEEN 700 AND 800;

-- 2. Change the status of reservations whose reservation IDs are 403 and 406 to Confirmed.
UPDATE reservation SET status='Confirmed' WHERE res_id IN (403,406);

-- 3. Delete passenger phone numbers that start with 790.
DELETE FROM passenger_phone WHERE phone_no LIKE '790%';

-- 4. Increase the salary of employees whose salary is greater than 50000 by 5000.
UPDATE employee SET salary=salary+5000 WHERE salary>50000;

-- 5. Delete the phone number of passenger with user ID 106.
DELETE FROM passenger_phone WHERE user_id=106;

-- 6. Insert a phone number for passenger 106 only if that phone number does not already exist.
INSERT INTO passenger_phone(user_id,phone_no)
SELECT 106,'7903684123'
FROM dual
WHERE NOT EXISTS(
    SELECT 1
    FROM passenger_phone
    WHERE user_id=106 AND phone_no='7903684123'
);

COMMIT;
