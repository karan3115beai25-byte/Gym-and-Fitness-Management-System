USE GymFitnessDB;


-- 1. INSERT MEMBER DATA

INSERT INTO MEMBER VALUES
('M001', 'Aarav', 'Sharma', 'aarav@gmail.com', '9876543210', '2003-05-12', 'Male', 175, 72, '2026-11-01'),
('M002', 'Priya', 'Verma', 'priya@gmail.com', '9876543211', '2004-08-20', 'Female', 162, 58, '2026-11-05'),
('M003', 'Rahul', 'Kumar', 'rahul@gmail.com', '9876543212', '2002-03-15', 'Male', 180, 80, '2026-11-10'),
('M004', 'Simran', 'Kaur', 'simran@gmail.com', '9876543213', '2003-09-25', 'Female', 165, 60, '2026-11-15'),
('M005', 'Arjun', 'Singh', 'arjun@gmail.com', '9876543214', '2001-12-10', 'Male', 178, 75, '2026-11-20');


-- 2. INSERT EMERGENCY CONTACT DATA

INSERT INTO EMERGENCY_CONTACT
(member_id, contact_name, relationship, contact_phone)
VALUES
('M001', 'Ramesh Sharma', 'Father', '9811111111'),
('M002', 'Suresh Verma', 'Father', '9811111112'),
('M003', 'Neha Kumar', 'Sister', '9811111113'),
('M004', 'Gurpreet Kaur', 'Mother', '9811111114'),
('M005', 'Amit Singh', 'Brother', '9811111115');


-- 3. INSERT TRAINER DATA

INSERT INTO TRAINER VALUES
('T001', 'Vikram Singh', 'vikram@gmail.com', '9898989891', 'Weight Training', 5),
('T002', 'Neha Sharma', 'neha@gmail.com', '9898989892', 'Yoga', 4),
('T003', 'Aman Verma', 'aman@gmail.com', '9898989893', 'Cardio', 3);


-- 4. INSERT TRAINER LANGUAGE DATA

INSERT INTO TRAINER_LANGUAGE VALUES
('T001', 'English'),
('T001', 'Hindi'),
('T002', 'Punjabi'),
('T002', 'English'),
('T003', 'Hindi');


-- 5. INSERT MEMBERSHIP PLAN DATA

INSERT INTO MEMBERSHIP_PLAN VALUES
('P001', 'Basic', 1, 2000, 'Basic gym access'),
('P002', 'Standard', 6, 10000, 'Gym and fitness classes'),
('P003', 'Premium', 12, 18000, 'All facilities and personal training');


-- 6. INSERT SUBSCRIPTION DATA

INSERT INTO SUBSCRIPTION VALUES
('SUB001', 'M001', 'P001', '2026-11-01', '2026-12-31', 'Expired'),
('SUB002', 'M002', 'P003', '2026-12-01', '2027-11-30', 'Active'),
('SUB003', 'M003', 'P002', '2026-11-10', '2027-05-09', 'Active'),
('SUB004', 'M004', 'P001', '2026-11-15', '2026-12-14', 'Expired'),
('SUB005', 'M005', 'P003', '2026-12-05', '2027-12-04', 'Active');


-- 7. INSERT PAYMENT DATA

INSERT INTO PAYMENT VALUES
('PAY001', 'SUB001', '2026-11-01', 2000, 'UPI', 'Completed'),
('PAY002', 'SUB002', '2026-12-01', 6000, 'Card', 'Completed'),
('PAY003', 'SUB003', '2026-11-10', 10000, 'Cash', 'Completed');


-- 8. INSERT WORKOUT SESSION DATA

INSERT INTO WORKOUT_SESSION VALUES
('WS001', 'M001', 'T001', '2026-12-01', 60, 'Strength training'),
('WS002', 'M002', 'T002', '2026-12-02', 45, 'Yoga session'),
('WS003', 'M003', 'T001', '2026-12-03', 50, 'Weight training'),
('WS004', 'M004', 'T003', '2026-12-04', 40, 'Cardio workout'),
('WS005', 'M005', 'T002', '2026-12-05', 60, 'Flexibility training');


-- 9. INSERT EXERCISE DATA

INSERT INTO EXERCISE VALUES
('EX001', 'Push Ups', 'Chest', 'Beginner'),
('EX002', 'Squats', 'Legs', 'Beginner'),
('EX003', 'Deadlift', 'Back', 'Advanced'),
('EX004', 'Plank', 'Core', 'Intermediate'),
('EX005', 'Bench Press', 'Chest', 'Intermediate');


-- 10. INSERT FITNESS CLASS DATA

INSERT INTO FITNESS_CLASS VALUES
('C001', 'Yoga Class', 'T002', '2026-12-20', '09:00:00', 60, 20),
('C002', 'Cardio Class', 'T003', '2026-12-21', '10:00:00', 45, 15),
('C003', 'Strength Training', 'T001', '2026-12-22', '11:00:00', 60, 10);


-- 11. INSERT CLASS ENROLMENT DATA

INSERT INTO CLASS_ENROLMENT
(class_id, member_id, enrolment_date, status)
VALUES
('C001', 'M001', '2026-12-10', 'Enrolled'),
('C002', 'M002', '2026-12-11', 'Enrolled'),
('C003', 'M003', '2026-12-12', 'Enrolled');


-- 12. INSERT SESSION EXERCISE DETAIL DATA

INSERT INTO SESSION_EXERCISE_DETAIL VALUES
('WS001', 'EX001', 3, 12, 0),
('WS001', 'EX002', 3, 15, 10),
('WS002', 'EX004', 2, 30, 0),
('WS003', 'EX003', 4, 8, 40),
('WS004', 'EX002', 3, 12, 15);


-- =========================================
-- BASIC SQL QUERIES
-- =========================================

-- 1. DISPLAY ALL MEMBERS

SELECT * FROM MEMBER;


-- 2. DISPLAY ALL TRAINERS

SELECT * FROM TRAINER;


-- 3. DISPLAY ALL MEMBERSHIP PLANS

SELECT * FROM MEMBERSHIP_PLAN;


-- 4. DISPLAY MEMBERS WITH UNIQUE GENDERS

SELECT DISTINCT gender
FROM MEMBER;


-- 5. DISPLAY MEMBERS IN ALPHABETICAL ORDER

SELECT *
FROM MEMBER
ORDER BY first_name ASC;


-- 6. DISPLAY MEMBERS WHOSE WEIGHT IS GREATER THAN 70

SELECT *
FROM MEMBER
WHERE weight_kg > 70;


-- 7. COUNT TOTAL MEMBERS

SELECT COUNT(*) AS total_members
FROM MEMBER;


-- 8. FIND AVERAGE MEMBER WEIGHT

SELECT AVG(weight_kg) AS average_weight
FROM MEMBER;


-- 9. FIND MAXIMUM AND MINIMUM WEIGHT

SELECT
MAX(weight_kg) AS maximum_weight,
MIN(weight_kg) AS minimum_weight
FROM MEMBER;


-- 10. TOTAL PAYMENT COLLECTION

SELECT SUM(amount) AS total_collection
FROM PAYMENT
WHERE payment_status = 'Completed';


-- 11. GROUP MEMBERS BY GENDER

SELECT gender, COUNT(*) AS total_members
FROM MEMBER
GROUP BY gender;


-- 12. GROUP SUBSCRIPTIONS BY STATUS

SELECT status, COUNT(*) AS total_subscriptions
FROM SUBSCRIPTION
GROUP BY status;


-- 13. DISPLAY PLANS WITH PRICE GREATER THAN 5000

SELECT *
FROM MEMBERSHIP_PLAN
WHERE price > 5000;


-- 14. DISPLAY MEMBERS WITH THEIR SUBSCRIPTION DETAILS

SELECT
M.member_id,
M.first_name,
M.last_name,
S.subscription_id,
S.start_date,
S.end_date,
S.status
FROM MEMBER M
INNER JOIN SUBSCRIPTION S
ON M.member_id = S.member_id;


-- 15. DISPLAY MEMBERS WITH THEIR PLAN DETAILS

SELECT
M.first_name,
MP.plan_name,
MP.price,
S.status
FROM MEMBER M
JOIN SUBSCRIPTION S
ON M.member_id = S.member_id
JOIN MEMBERSHIP_PLAN MP
ON S.plan_id = MP.plan_id;


-- 16. DISPLAY PAYMENT DETAILS WITH MEMBER NAME

SELECT
M.first_name,
P.payment_id,
P.amount,
P.payment_date,
P.payment_method
FROM MEMBER M
JOIN SUBSCRIPTION S
ON M.member_id = S.member_id
JOIN PAYMENT P
ON S.subscription_id = P.subscription_id;


-- 17. DISPLAY TRAINERS AND THEIR LANGUAGES

SELECT
T.trainer_name,
TL.language_name
FROM TRAINER T
JOIN TRAINER_LANGUAGE TL
ON T.trainer_id = TL.trainer_id;


-- 18. DISPLAY MEMBERS WHO HAVE ENROLLED IN FITNESS CLASSES

SELECT
M.first_name,
FC.class_name,
CE.status
FROM MEMBER M
JOIN CLASS_ENROLMENT CE
ON M.member_id = CE.member_id
JOIN FITNESS_CLASS FC
ON CE.class_id = FC.class_id;


-- 19. DISPLAY WORKOUT DETAILS WITH TRAINER NAME

SELECT
M.first_name,
T.trainer_name,
WS.session_date,
WS.duration_minutes
FROM WORKOUT_SESSION WS
JOIN MEMBER M
ON WS.member_id = M.member_id
JOIN TRAINER T
ON WS.trainer_id = T.trainer_id;


-- 20. DISPLAY MEMBERS HAVING ACTIVE SUBSCRIPTIONS

SELECT
M.member_id,
M.first_name,
S.end_date
FROM MEMBER M
JOIN SUBSCRIPTION S
ON M.member_id = S.member_id
WHERE S.status = 'Active'
AND CURDATE() BETWEEN S.start_date AND S.end_date;


-- 21. DISPLAY MEMBERS WHO HAVE NOT ENROLLED IN ANY CLASS

SELECT *
FROM MEMBER
WHERE member_id NOT IN (
    SELECT member_id
    FROM CLASS_ENROLMENT
);


-- 22. DISPLAY MEMBERS HAVING WEIGHT ABOVE AVERAGE

SELECT *
FROM MEMBER
WHERE weight_kg > (
    SELECT AVG(weight_kg)
    FROM MEMBER
);


-- 23. DISPLAY CLASSES WITH ENROLMENT COUNT

SELECT
FC.class_name,
COUNT(CE.enrolment_id) AS total_enrolments
FROM FITNESS_CLASS FC
LEFT JOIN CLASS_ENROLMENT CE
ON FC.class_id = CE.class_id
GROUP BY FC.class_id, FC.class_name;


-- 24. DISPLAY MEMBERS WHO HAVE MADE PAYMENTS

SELECT DISTINCT
M.member_id,
M.first_name,
M.last_name
FROM MEMBER M
JOIN SUBSCRIPTION S
ON M.member_id = S.member_id
JOIN PAYMENT P
ON S.subscription_id = P.subscription_id;


-- 25. DISPLAY EXERCISES USED IN WORKOUT SESSIONS

SELECT
E.exercise_name,
E.muscle_group,
SED.sets,
SED.reps
FROM EXERCISE E
JOIN SESSION_EXERCISE_DETAIL SED
ON E.exercise_id = SED.exercise_id;


-- 26. UPDATE MEMBER WEIGHT

UPDATE MEMBER
SET weight_kg = 74
WHERE member_id = 'M001';


-- 27. UPDATE SUBSCRIPTION STATUS

UPDATE SUBSCRIPTION
SET status = 'Expired'
WHERE end_date < CURDATE();


-- 28. DELETE A CLASS ENROLMENT

DELETE FROM CLASS_ENROLMENT
WHERE enrolment_id = 3;


-- 29. UNION OF MEMBER AND TRAINER NAMES

SELECT first_name AS person_name
FROM MEMBER

UNION

SELECT trainer_name
FROM TRAINER;


-- 30. DISPLAY MEMBERS USING LIKE

SELECT *
FROM MEMBER
WHERE first_name LIKE 'A%';


-- 31. DISPLAY MEMBERS USING BETWEEN

SELECT *
FROM MEMBER
WHERE weight_kg BETWEEN 60 AND 80;


-- 32. DISPLAY MEMBERS USING IN

SELECT *
FROM MEMBER
WHERE gender IN ('Male', 'Female');


-- 33. DISPLAY PLANS USING HAVING

SELECT
duration_months,
COUNT(*) AS total_plans
FROM MEMBERSHIP_PLAN
GROUP BY duration_months
HAVING COUNT(*) >= 1;


-- 34. DISPLAY MEMBER AND EMERGENCY CONTACT DETAILS

SELECT
M.first_name,
EC.contact_name,
EC.relationship,
EC.contact_phone
FROM MEMBER M
LEFT JOIN EMERGENCY_CONTACT EC
ON M.member_id = EC.member_id;


-- 35. DISPLAY TOTAL PAYMENTS MADE BY EACH MEMBER

SELECT
M.member_id,
M.first_name,
COALESCE(SUM(P.amount), 0) AS total_paid
FROM MEMBER M
LEFT JOIN SUBSCRIPTION S
ON M.member_id = S.member_id
LEFT JOIN PAYMENT P
ON S.subscription_id = P.subscription_id
AND P.payment_status = 'Completed'
GROUP BY M.member_id, M.first_name;


-- VERIFY ALL TABLES

SELECT * FROM MEMBER;
SELECT * FROM EMERGENCY_CONTACT;
SELECT * FROM TRAINER;
SELECT * FROM TRAINER_LANGUAGE;
SELECT * FROM MEMBERSHIP_PLAN;
SELECT * FROM SUBSCRIPTION;
SELECT * FROM PAYMENT;
SELECT * FROM WORKOUT_SESSION;
SELECT * FROM EXERCISE;
SELECT * FROM FITNESS_CLASS;
SELECT * FROM CLASS_ENROLMENT;
SELECT * FROM SESSION_EXERCISE_DETAIL;