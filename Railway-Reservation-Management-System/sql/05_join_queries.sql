-- Join Queries - Inner and Outer join

-- 1. Display the first name, last name, reservation ID, and fare of passengers who have made reservations.
SELECT p.first_name,p.last_name,r.res_id,r.fare
FROM passenger p INNER JOIN reservation r ON p.user_id=r.pass_id;

-- 2. Display the reservation ID, train number, train name, and journey date for each reservation.
SELECT r.res_id,t.train_no,t.train_name,r.journey_date
FROM reservation r INNER JOIN train t ON r.train_id=t.train_id;

-- 3. Display train names along with their coach numbers and coach types.
SELECT t.train_name,c.coach_no,c.coach_type
FROM train t INNER JOIN coach c ON t.train_id=c.train_id;

-- 4. Display all trains and their coaches, including trains that do not have any coach.
SELECT t.train_id,t.train_name,c.coach_id,c.coach_no
FROM train t LEFT OUTER JOIN coach c ON t.train_id=c.train_id;

-- 5. Display all reservations and their corresponding payment details, including reservations without payment records.
SELECT r.res_id,r.fare,p.payment_id,p.amount,p.pay_status
FROM reservation r LEFT OUTER JOIN payment p ON r.res_id=p.res_id;

-- 6. Display all payments and the corresponding reservation details, including payments even if a matching reservation is unavailable.
SELECT p.payment_id,p.amount,p.pay_status,r.res_id,r.fare
FROM payment p RIGHT OUTER JOIN reservation r ON p.res_id=r.res_id;
