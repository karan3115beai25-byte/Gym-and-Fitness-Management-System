CREATE DATABASE IF NOT EXISTS GymFitnessDB;

USE GymFitnessDB;


-- 1. MEMBER TABLE

CREATE TABLE MEMBER (
    member_id VARCHAR(10) PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15) UNIQUE,
    dob DATE,
    gender VARCHAR(10),
    height_cm DECIMAL(5,2),
    weight_kg DECIMAL(5,2),
    join_date DATE NOT NULL,

    CHECK (gender IN ('Male', 'Female', 'Other')),
    CHECK (height_cm IS NULL OR height_cm > 0),
    CHECK (weight_kg IS NULL OR weight_kg > 0)
);


-- 2. EMERGENCY CONTACT TABLE

CREATE TABLE EMERGENCY_CONTACT (
    contact_id INT AUTO_INCREMENT PRIMARY KEY,
    member_id VARCHAR(10) NOT NULL,
    contact_name VARCHAR(100) NOT NULL,
    relationship VARCHAR(50),
    contact_phone VARCHAR(15) NOT NULL,

    FOREIGN KEY (member_id)
    REFERENCES MEMBER(member_id)
    ON DELETE CASCADE
);


-- 3. TRAINER TABLE

CREATE TABLE TRAINER (
    trainer_id VARCHAR(10) PRIMARY KEY,
    trainer_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15) UNIQUE,
    specialization VARCHAR(100),
    experience_years INT DEFAULT 0,

    CHECK (experience_years >= 0)
);


-- 4. TRAINER LANGUAGE TABLE

CREATE TABLE TRAINER_LANGUAGE (
    trainer_id VARCHAR(10),
    language_name VARCHAR(50),

    PRIMARY KEY (trainer_id, language_name),

    FOREIGN KEY (trainer_id)
    REFERENCES TRAINER(trainer_id)
    ON DELETE CASCADE
);


-- 5. MEMBERSHIP PLAN TABLE

CREATE TABLE MEMBERSHIP_PLAN (
    plan_id VARCHAR(10) PRIMARY KEY,
    plan_name VARCHAR(50) NOT NULL,
    duration_months INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    description VARCHAR(255),

    CHECK (duration_months > 0),
    CHECK (price >= 0)
);


-- 6. SUBSCRIPTION TABLE

CREATE TABLE SUBSCRIPTION (
    subscription_id VARCHAR(10) PRIMARY KEY,
    member_id VARCHAR(10) NOT NULL,
    plan_id VARCHAR(10) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    status VARCHAR(20) DEFAULT 'Active',

    FOREIGN KEY (member_id)
    REFERENCES MEMBER(member_id),

    FOREIGN KEY (plan_id)
    REFERENCES MEMBERSHIP_PLAN(plan_id),

    CHECK (end_date >= start_date),
    CHECK (status IN ('Active', 'Expired', 'Cancelled'))
);


-- 7. PAYMENT TABLE

CREATE TABLE PAYMENT (
    payment_id VARCHAR(10) PRIMARY KEY,
    subscription_id VARCHAR(10) NOT NULL,
    payment_date DATE NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_method VARCHAR(30),
    payment_status VARCHAR(20) DEFAULT 'Completed',

    FOREIGN KEY (subscription_id)
    REFERENCES SUBSCRIPTION(subscription_id),

    CHECK (amount > 0),
    CHECK (payment_method IN ('Cash', 'UPI', 'Card', 'Net Banking')),
    CHECK (payment_status IN ('Completed', 'Pending', 'Failed'))
);


-- 8. WORKOUT SESSION TABLE

CREATE TABLE WORKOUT_SESSION (
    session_id VARCHAR(10) PRIMARY KEY,
    member_id VARCHAR(10) NOT NULL,
    trainer_id VARCHAR(10) NOT NULL,
    session_date DATE NOT NULL,
    duration_minutes INT NOT NULL,
    notes VARCHAR(255),

    FOREIGN KEY (member_id)
    REFERENCES MEMBER(member_id),

    FOREIGN KEY (trainer_id)
    REFERENCES TRAINER(trainer_id),

    CHECK (duration_minutes > 0)
);


-- 9. EXERCISE TABLE

CREATE TABLE EXERCISE (
    exercise_id VARCHAR(10) PRIMARY KEY,
    exercise_name VARCHAR(100) NOT NULL,
    muscle_group VARCHAR(50),
    difficulty VARCHAR(20),

    CHECK (difficulty IN ('Beginner', 'Intermediate', 'Advanced'))
);


-- 10. FITNESS CLASS TABLE

CREATE TABLE FITNESS_CLASS (
    class_id VARCHAR(10) PRIMARY KEY,
    class_name VARCHAR(100) NOT NULL,
    trainer_id VARCHAR(10) NOT NULL,
    class_date DATE NOT NULL,
    start_time TIME NOT NULL,
    duration_minutes INT NOT NULL,
    capacity INT NOT NULL,

    FOREIGN KEY (trainer_id)
    REFERENCES TRAINER(trainer_id),

    CHECK (duration_minutes > 0),
    CHECK (capacity > 0)
);


-- 11. CLASS ENROLMENT TABLE

CREATE TABLE CLASS_ENROLMENT (
    enrolment_id INT AUTO_INCREMENT PRIMARY KEY,
    class_id VARCHAR(10) NOT NULL,
    member_id VARCHAR(10) NOT NULL,
    enrolment_date DATE NOT NULL,
    status VARCHAR(20) DEFAULT 'Enrolled',

    FOREIGN KEY (class_id)
    REFERENCES FITNESS_CLASS(class_id),

    FOREIGN KEY (member_id)
    REFERENCES MEMBER(member_id),

    UNIQUE (class_id, member_id),

    CHECK (status IN ('Enrolled', 'Cancelled', 'Attended'))
);


-- 12. SESSION EXERCISE DETAIL TABLE

CREATE TABLE SESSION_EXERCISE_DETAIL (
    session_id VARCHAR(10),
    exercise_id VARCHAR(10),
    sets INT NOT NULL,
    reps INT NOT NULL,
    weight_kg DECIMAL(6,2),

    PRIMARY KEY (session_id, exercise_id),

    FOREIGN KEY (session_id)
    REFERENCES WORKOUT_SESSION(session_id)
    ON DELETE CASCADE,

    FOREIGN KEY (exercise_id)
    REFERENCES EXERCISE(exercise_id),

    CHECK (sets > 0),
    CHECK (reps > 0),
    CHECK (weight_kg IS NULL OR weight_kg >= 0)
);


-- CHECK ALL TABLES

SHOW TABLES;