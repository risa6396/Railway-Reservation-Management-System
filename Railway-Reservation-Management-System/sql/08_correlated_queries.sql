-- Correlated Queries

-- 1. Display reservations whose fare is greater than the average fare of reservations for the same train.
SELECT r.res_id,r.train_id,r.fare FROM reservation r
WHERE r.fare>(SELECT AVG(r2.fare) FROM reservation r2
WHERE r2.train_id=r.train_id);

-- 2. Display coaches whose total seats are greater than the average total seats of coaches belonging to the same train.
SELECT c.coach_id,c.train_id,c.total_seats FROM coach c
WHERE c.total_seats>(SELECT AVG(c2.total_seats) FROM coach c2
WHERE c2.train_id=c.train_id);

-- 3. Display seat allocations whose seat number is greater than the average seat number of the same coach.
SELECT s.coach_id,s.seat_number,s.seat_type FROM seat_allocation s
WHERE s.seat_number>(SELECT AVG(s2.seat_number) FROM seat_allocation s2
WHERE s2.coach_id=s.coach_id);

-- 4. Display reservations whose fare is greater than the minimum fare of the same train.
SELECT r.res_id,r.train_id,r.fare FROM reservation r
WHERE r.fare>(SELECT MIN(r2.fare) FROM reservation r2
WHERE r2.train_id=r.train_id);
