-- Queries using GROUP BY and HAVING clause

-- 1. Find the number of reservations made for each train.
SELECT train_id,COUNT(*)
FROM reservation
GROUP BY train_id
HAVING COUNT(*)>=1;

-- 2. Find the average reservation fare for each train where the average fare is greater than 700.
SELECT train_id,AVG(fare) AS avg_fare
FROM reservation
GROUP BY train_id
HAVING AVG(fare)>700;

-- 3. Find the number of seats allocated to each coach where at least two seats are allocated.
SELECT coach_id,COUNT(*)
FROM seat_allocation
GROUP BY coach_id
HAVING COUNT(*)>=2;

-- 4. Find the total payment amount for each payment mode where the total is greater than 700.
SELECT pay_mode,SUM(amount)
FROM payment
GROUP BY pay_mode
HAVING SUM(amount)>700;

-- 5. Find the number of employees for each designation where at least one employee exists.
SELECT designation,COUNT(*)
FROM employee
GROUP BY designation
HAVING COUNT(*)>=1;

-- 6. Find the number of trains for each train type.
SELECT train_type,COUNT(*)
FROM train
GROUP BY train_type
HAVING COUNT(*)>=1;
