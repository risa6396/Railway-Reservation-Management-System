-- Demo data based on the submitted project report.
-- Public-repository note: email/password values are sanitized demo values.

INSERT INTO app_user VALUES (101,'Radhika','radhika@example.com','Demo101','Passenger');
INSERT INTO app_user VALUES (102,'Anvesha','anvesha@example.com','Demo102','Passenger');
INSERT INTO app_user VALUES (103,'Manisha','manisha@example.com','Demo103','Passenger');
INSERT INTO app_user VALUES (104,'Bhumika','bhumika@example.com','Demo104','Passenger');
INSERT INTO app_user VALUES (105,'Rajkumar','rajkumar@example.com','Demo105','Passenger');
INSERT INTO app_user VALUES (106,'Shivam','shivam@example.com','Demo106','Passenger');
INSERT INTO app_user VALUES (107,'Partik','partik@example.com','Demo107','Employee');
INSERT INTO app_user VALUES (108,'Muskan','muskan@example.com','Demo108','Employee');
INSERT INTO app_user VALUES (109,'Jansi','jansi@example.com','Demo109','Employee');
INSERT INTO app_user VALUES (110,'Prashant','prashant@example.com','Demo110','Employee');
INSERT INTO app_user VALUES (111,'Akshat','akshat@example.com','Demo111','Employee');
INSERT INTO app_user VALUES (112,'Sudhanshu','sudhanshu@example.com','Demo112','Employee');
INSERT INTO app_user VALUES (113,'Chestha','chestha@example.com','Demo113','Employee');
INSERT INTO app_user VALUES (114,'Harsh','harsh@example.com','Demo114','Employee');

INSERT INTO employee VALUES (107,'emp001','Partik Gurung','Manager',60000);
INSERT INTO employee VALUES (108,'emp002','Muskan Kumari','Supervisor',70000);
INSERT INTO employee VALUES (109,'emp003','Jansi Chaturvedi','Supervisor',70000);
INSERT INTO employee VALUES (110,'emp004','Prashant Yadav','Head',90000);
INSERT INTO employee VALUES (111,'emp005','Akshat Gupta','Clerk',50000);
INSERT INTO employee VALUES (112,'emp006','Sudhanshu Dhakrey','Clerk',50000);
INSERT INTO employee VALUES (113,'emp007','Chestha Sant','Manager',60000);
INSERT INTO employee VALUES (114,'emp008','Harsh Tomar','Clerk',50000);

INSERT INTO passenger VALUES (101,'Radhika',NULL,'Rathore',20,'F');
INSERT INTO passenger VALUES (102,'Anvesha',NULL,'Sharma',22,'F');
INSERT INTO passenger VALUES (103,'Manisha','Sai','Kona',21,'F');
INSERT INTO passenger VALUES (104,'Bhumika',NULL,'Tomar',21,'F');
INSERT INTO passenger VALUES (105,'Rajkumar',NULL,'Jaiswal',21,'M');
INSERT INTO passenger VALUES (106,'Shivam',NULL,'Kumar',23,'M');

INSERT INTO passenger_phone VALUES (101,'7417049090');
INSERT INTO passenger_phone VALUES (102,'9460568484');
INSERT INTO passenger_phone VALUES (103,'9668629334');
INSERT INTO passenger_phone VALUES (104,'8279530748');
INSERT INTO passenger_phone VALUES (105,'7489834744');
INSERT INTO passenger_phone VALUES (106,'7903684123');
INSERT INTO passenger_phone VALUES (101,'7906618205');
INSERT INTO passenger_phone VALUES (104,'9719311215');

INSERT INTO station VALUES (1,'Chennai Central','Chennai','Tamil Nadu');
INSERT INTO station VALUES (2,'Katpadi Junction','Vellore','Tamil Nadu');
INSERT INTO station VALUES (3,'Bengaluru City','Bengaluru','Karnataka');
INSERT INTO station VALUES (4,'Mysuru Junction','Mysuru','Karnataka');
INSERT INTO station VALUES (5,'Hyderabad Deccan','Hyderabad','Telangana');
INSERT INTO station VALUES (6,'Secunderabad','Hyderabad','Telangana');
INSERT INTO station VALUES (8,'Coimbatore Junction','Coimbatore','Tamil Nadu');
INSERT INTO station VALUES (9,'Madurai Junction','Madurai','Tamil Nadu');
INSERT INTO station VALUES (10,'Kochi Junction','Kochi','Kerala');
INSERT INTO station VALUES (7,'Vijayawada Junction','Vijayawada','AP');

INSERT INTO train VALUES (201,'12627','Karnataka Express','Express',1,3);
INSERT INTO train VALUES (202,'12608','Lalbagh Express','Superfast',3,1);
INSERT INTO train VALUES (203,'12760','Charminar Express','Express',1,6);
INSERT INTO train VALUES (204,'12007','Shatabdi Express','Shatabdi',1,3);
INSERT INTO train VALUES (205,'12976','Jaipur Superfast','Superfast',5,1);
INSERT INTO train VALUES (206,'12674','Cheran Express','Express',8,1);

INSERT INTO train_route VALUES (201,1,1,'06:00','06:15',0);
INSERT INTO train_route VALUES (201,2,2,'07:45','07:50',120);
INSERT INTO train_route VALUES (201,3,3,'11:30','11:45',360);
INSERT INTO train_route VALUES (202,3,1,'05:30','05:45',0);
INSERT INTO train_route VALUES (202,2,2,'09:15','09:20',240);
INSERT INTO train_route VALUES (202,1,3,'12:00','12:15',360);
INSERT INTO train_route VALUES (203,1,1,'07:00','07:15',0);
INSERT INTO train_route VALUES (203,7,2,'12:00','12:10',430);
INSERT INTO train_route VALUES (203,6,3,'18:00','18:15',760);

INSERT INTO coach VALUES (301,201,'S1','SL',72);
INSERT INTO coach VALUES (302,201,'A1','3A',64);
INSERT INTO coach VALUES (303,202,'S1','SL',72);
INSERT INTO coach VALUES (304,202,'B1','2A',54);
INSERT INTO coach VALUES (305,203,'S1','SL',72);
INSERT INTO coach VALUES (306,203,'A1','3A',64);
INSERT INTO coach VALUES (307,204,'C1','CC',78);
INSERT INTO coach VALUES (308,205,'A1','3A',64);
INSERT INTO coach VALUES (309,206,'S1','SL',72);

INSERT INTO seat_allocation VALUES (301,1,'Lower','Booked');
INSERT INTO seat_allocation VALUES (301,2,'Middle','Booked');
INSERT INTO seat_allocation VALUES (301,3,'Upper','Available');
INSERT INTO seat_allocation VALUES (301,4,'Lower','Available');
INSERT INTO seat_allocation VALUES (301,5,'Middle','Available');
INSERT INTO seat_allocation VALUES (301,6,'Upper','Booked');
INSERT INTO seat_allocation VALUES (302,1,'Lower','Available');
INSERT INTO seat_allocation VALUES (302,2,'Upper','Available');
INSERT INTO seat_allocation VALUES (303,1,'Lower','Booked');
INSERT INTO seat_allocation VALUES (303,2,'Middle','Available');
INSERT INTO seat_allocation VALUES (305,1,'Lower','Booked');
INSERT INTO seat_allocation VALUES (305,2,'Upper','Available');

INSERT INTO reservation VALUES (401,101,201,301,1,TO_DATE('01-NOV-2026','DD-MON-YYYY'),1,3,TO_DATE('10-OCT-2026','DD-MON-YYYY'),800,'Confirmed');
INSERT INTO reservation VALUES (402,102,201,301,2,TO_DATE('02-NOV-2026','DD-MON-YYYY'),2,3,TO_DATE('11-OCT-2026','DD-MON-YYYY'),800,'Confirmed');
INSERT INTO reservation VALUES (403,103,202,303,1,TO_DATE('03-NOV-2026','DD-MON-YYYY'),3,1,TO_DATE('12-OCT-2026','DD-MON-YYYY'),750,'Confirmed');
INSERT INTO reservation VALUES (404,104,203,305,1,TO_DATE('04-NOV-2026','DD-MON-YYYY'),1,6,TO_DATE('13-OCT-2026','DD-MON-YYYY'),1200,'Confirmed');
INSERT INTO reservation VALUES (405,105,201,301,6,TO_DATE('05-NOV-2026','DD-MON-YYYY'),1,3,TO_DATE('14-OCT-2026','DD-MON-YYYY'),900,'Confirmed');
INSERT INTO reservation VALUES (406,106,202,303,2,TO_DATE('06-NOV-2026','DD-MON-YYYY'),2,1,TO_DATE('15-OCT-2026','DD-MON-YYYY'),700,'Waitlisted');

INSERT INTO payment VALUES (501,401,TO_DATE('10-OCT-2026','DD-MON-YYYY'),850,'UPI','Success','TXN001');
INSERT INTO payment VALUES (502,402,TO_DATE('11-OCT-2026','DD-MON-YYYY'),800,'Card','Success','TXN002');
INSERT INTO payment VALUES (503,403,TO_DATE('12-OCT-2026','DD-MON-YYYY'),750,'UPI','Success','TXN003');
INSERT INTO payment VALUES (504,404,TO_DATE('13-OCT-2026','DD-MON-YYYY'),1200,'Net-Banking','Success','TXN004');
INSERT INTO payment VALUES (505,405,TO_DATE('14-OCT-2026','DD-MON-YYYY'),900,'Card','Success','TXN005');
INSERT INTO payment VALUES (506,406,TO_DATE('15-OCT-2026','DD-MON-YYYY'),700,'UPI','Success','TXN006');

INSERT INTO train_schedule VALUES (601,201,TO_DATE('01-NOV-2026','DD-MON-YYYY'),1,'06:00','06:15','06:02','06:17','delayed');
INSERT INTO train_schedule VALUES (602,202,TO_DATE('02-NOV-2026','DD-MON-YYYY'),3,'05:30','05:45','05:30','05:45','on-time');
INSERT INTO train_schedule VALUES (603,203,TO_DATE('03-NOV-2026','DD-MON-YYYY'),5,'07:00','07:15','07:10','07:25','delayed');
INSERT INTO train_schedule VALUES (604,204,TO_DATE('04-NOV-2026','DD-MON-YYYY'),2,'08:00','08:10','08:00','08:10','on-time');
INSERT INTO train_schedule VALUES (605,205,TO_DATE('05-NOV-2026','DD-MON-YYYY'),4,'09:00','09:15',NULL,NULL,'cancelled');
INSERT INTO train_schedule VALUES (606,206,TO_DATE('06-NOV-2026','DD-MON-YYYY'),6,'10:00','10:15','10:01','10:16','on-time');

COMMIT;
