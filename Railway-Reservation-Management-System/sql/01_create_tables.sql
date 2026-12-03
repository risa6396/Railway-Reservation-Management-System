-- Railway Reservation & Operations Management Database
-- Oracle SQL / SQL*Plus

CREATE TABLE app_user(
    user_id NUMBER PRIMARY KEY,
    username VARCHAR(20) NOT NULL UNIQUE,
    email VARCHAR(40) NOT NULL UNIQUE,
    password VARCHAR(15) NOT NULL,
    user_type VARCHAR(10) NOT NULL,
    CONSTRAINT chk_user_type CHECK (user_type IN ('Employee','Passenger'))
);

CREATE TABLE employee(
    user_id NUMBER PRIMARY KEY,
    emp_code VARCHAR(15) NOT NULL UNIQUE,
    emp_name VARCHAR(20) NOT NULL,
    designation VARCHAR(15) NOT NULL,
    salary NUMBER(10,2) NOT NULL,
    CONSTRAINT fk_emp_user FOREIGN KEY(user_id) REFERENCES app_user(user_id),
    CONSTRAINT chk_emp_salary CHECK(salary>0)
);

CREATE TABLE passenger(
    user_id NUMBER PRIMARY KEY,
    first_name VARCHAR(15) NOT NULL,
    middle_name VARCHAR(15),
    last_name VARCHAR(15),
    age NUMBER(3) NOT NULL,
    gender CHAR(1) NOT NULL,
    CONSTRAINT fk_pass_user FOREIGN KEY(user_id) REFERENCES app_user(user_id),
    CONSTRAINT chk_pass_age CHECK(age BETWEEN 1 AND 120),
    CONSTRAINT chk_pass_gender CHECK(gender IN ('M','F'))
);

CREATE TABLE passenger_phone(
    user_id NUMBER NOT NULL,
    phone_no VARCHAR(12) NOT NULL,
    CONSTRAINT pk_passenger_phone PRIMARY KEY(user_id,phone_no),
    CONSTRAINT fk_passenger_phone FOREIGN KEY(user_id) REFERENCES passenger(user_id)
);

CREATE TABLE station(
    station_id NUMBER PRIMARY KEY,
    station_name VARCHAR(30) NOT NULL UNIQUE,
    city VARCHAR(10) NOT NULL,
    state VARCHAR(10) NOT NULL
);

CREATE TABLE train(
    train_id NUMBER PRIMARY KEY,
    train_no VARCHAR(10) NOT NULL UNIQUE,
    train_name VARCHAR(15) NOT NULL,
    train_type VARCHAR(15) NOT NULL,
    source_station NUMBER NOT NULL,
    destination_station NUMBER NOT NULL,
    CONSTRAINT fk_train_source FOREIGN KEY(source_station) REFERENCES station(station_id),
    CONSTRAINT fk_train_destination FOREIGN KEY(destination_station) REFERENCES station(station_id),
    CONSTRAINT chk_train_type CHECK(train_type IN('Express','Superfast','Passenger','Rajdhani','Shatabdi')),
    CONSTRAINT chk_train_stations CHECK(source_station <> destination_station)
);

CREATE TABLE train_route(
    train_id NUMBER NOT NULL,
    station_id NUMBER NOT NULL,
    sequence_no NUMBER NOT NULL,
    arrival_time VARCHAR(5),
    departure_time VARCHAR(5),
    distance_km NUMBER(5,2),
    CONSTRAINT pk_train_route PRIMARY KEY(train_id,station_id),
    CONSTRAINT fk_train_route FOREIGN KEY(train_id) REFERENCES train(train_id),
    CONSTRAINT fk_route_station FOREIGN KEY(station_id) REFERENCES station(station_id),
    CONSTRAINT uniq_train_sequence UNIQUE(train_id,sequence_no),
    CONSTRAINT chk_sequence CHECK(sequence_no>0),
    CONSTRAINT chk_distance CHECK(distance_km>=0)
);

CREATE TABLE coach(
    coach_id NUMBER PRIMARY KEY,
    train_id NUMBER NOT NULL,
    coach_no VARCHAR(10) NOT NULL,
    coach_type VARCHAR(10) NOT NULL,
    total_seats NUMBER NOT NULL,
    CONSTRAINT fk_coach_train FOREIGN KEY(train_id) REFERENCES train(train_id),
    CONSTRAINT uniq_train_coach UNIQUE(train_id,coach_no),
    CONSTRAINT uniq_train_coachid UNIQUE(train_id,coach_id),
    CONSTRAINT chk_coach_type CHECK(coach_type IN('SL','3A','2A','1A','CC')),
    CONSTRAINT chk_total_seats CHECK(total_seats>0)
);

CREATE TABLE seat_allocation(
    coach_id NUMBER NOT NULL,
    seat_number NUMBER NOT NULL,
    seat_type VARCHAR(10) NOT NULL,
    seat_status VARCHAR(10) NOT NULL,
    CONSTRAINT pk_seat_allocation PRIMARY KEY(coach_id,seat_number),
    CONSTRAINT fk_seat_coach FOREIGN KEY(coach_id) REFERENCES coach(coach_id),
    CONSTRAINT chk_seat_type CHECK(seat_type IN('Lower','Middle','Upper','Side-Lower','Side-upper')),
    CONSTRAINT chk_seat_status CHECK(seat_status IN('Available','Booked','Blocked')),
    CONSTRAINT chk_seat_number CHECK(seat_number>0)
);

CREATE TABLE reservation(
    res_id NUMBER PRIMARY KEY,
    pass_id NUMBER NOT NULL,
    train_id NUMBER NOT NULL,
    coach_id NUMBER NOT NULL,
    seat_number NUMBER NOT NULL,
    journey_date DATE NOT NULL,
    boarding_station NUMBER NOT NULL,
    destination_station NUMBER NOT NULL,
    booking_date DATE DEFAULT SYSDATE NOT NULL,
    fare NUMBER(10,2) NOT NULL,
    status VARCHAR(15) NOT NULL,
    CONSTRAINT fk_res_pass FOREIGN KEY(pass_id) REFERENCES passenger(user_id),
    CONSTRAINT fk_res_train FOREIGN KEY(train_id) REFERENCES train(train_id),
    CONSTRAINT fk_res_coach FOREIGN KEY(train_id,coach_id) REFERENCES coach(train_id,coach_id),
    CONSTRAINT fk_res_seat FOREIGN KEY(coach_id,seat_number) REFERENCES seat_allocation(coach_id,seat_number),
    CONSTRAINT fk_res_boarding FOREIGN KEY(boarding_station) REFERENCES station(station_id),
    CONSTRAINT fk_res_destination FOREIGN KEY(destination_station) REFERENCES station(station_id),
    CONSTRAINT chk_fare CHECK(fare>0),
    CONSTRAINT chk_res_status CHECK(status IN('Confirmed','Cancelled','Waitlisted')),
    CONSTRAINT chk_res_stations CHECK(boarding_station<>destination_station)
);

CREATE TABLE payment(
    payment_id NUMBER PRIMARY KEY,
    res_id NUMBER NOT NULL UNIQUE,
    payment_date DATE DEFAULT SYSDATE NOT NULL,
    amount NUMBER(10,2) NOT NULL,
    pay_mode VARCHAR(15) NOT NULL,
    pay_status VARCHAR(15) NOT NULL,
    transaction_ref VARCHAR(40) NOT NULL UNIQUE,
    CONSTRAINT fk_pay_res FOREIGN KEY(res_id) REFERENCES reservation(res_id),
    CONSTRAINT chk_pay_amount CHECK(amount>0),
    CONSTRAINT chk_pay_mode CHECK(pay_mode IN('UPI','Card','Net-Banking','Cash')),
    CONSTRAINT chk_pay_status CHECK(pay_status IN('Success','Failed','Refunded'))
);

CREATE TABLE train_schedule(
    schedule_id NUMBER PRIMARY KEY,
    train_id NUMBER NOT NULL,
    running_date DATE NOT NULL,
    platform_no NUMBER,
    scheduled_arrival VARCHAR(5),
    scheduled_departure VARCHAR(5),
    actual_arrival VARCHAR(5),
    actual_departure VARCHAR(5),
    op_status VARCHAR(10) NOT NULL,
    CONSTRAINT fk_schedule_train FOREIGN KEY(train_id) REFERENCES train(train_id),
    CONSTRAINT chk_platform CHECK(platform_no>0),
    CONSTRAINT chk_op_status CHECK(op_status IN('on-time','delayed','cancelled'))
);
