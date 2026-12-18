USE GymFitnessDB;

DELIMITER $$


-- =========================================
-- STORED PROCEDURE 1
-- DISPLAY ALL MEMBERS
-- =========================================

CREATE PROCEDURE sp_display_members()
BEGIN
    SELECT *
    FROM MEMBER;
END $$


-- =========================================
-- STORED PROCEDURE 2
-- ENROL MEMBER IN FITNESS CLASS
-- =========================================

CREATE PROCEDURE sp_enrol_member_in_class(
    IN p_member_id VARCHAR(10),
    IN p_class_id VARCHAR(10)
)
BEGIN

    INSERT INTO CLASS_ENROLMENT
    (class_id, member_id, enrolment_date, status)

    VALUES
    (p_class_id, p_member_id, CURDATE(), 'Enrolled');

END $$


-- =========================================
-- FUNCTION 1
-- CALCULATE MEMBER BMI
-- =========================================

CREATE FUNCTION fn_calculate_bmi(
    p_member_id VARCHAR(10)
)
RETURNS DECIMAL(10,2)
DETERMINISTIC
READS SQL DATA
BEGIN

    DECLARE v_weight DECIMAL(5,2);
    DECLARE v_height DECIMAL(5,2);
    DECLARE v_bmi DECIMAL(10,2);

    SELECT weight_kg, height_cm
    INTO v_weight, v_height
    FROM MEMBER
    WHERE member_id = p_member_id;

    IF v_height IS NULL OR v_height <= 0 THEN
        RETURN NULL;
    END IF;

    SET v_bmi = v_weight / ((v_height / 100) * (v_height / 100));

    RETURN v_bmi;

END $$


-- =========================================
-- FUNCTION 2
-- CALCULATE TOTAL PAYMENT OF MEMBER
-- =========================================

CREATE FUNCTION fn_total_member_payment(
    p_member_id VARCHAR(10)
)
RETURNS DECIMAL(10,2)
DETERMINISTIC
READS SQL DATA
BEGIN

    DECLARE v_total DECIMAL(10,2);

    SELECT COALESCE(SUM(P.amount), 0)
    INTO v_total
    FROM SUBSCRIPTION S
    JOIN PAYMENT P
    ON S.subscription_id = P.subscription_id
    WHERE S.member_id = p_member_id
    AND P.payment_status = 'Completed';

    RETURN v_total;

END $$


-- =========================================
-- TRIGGER 1
-- VALIDATE PAYMENT AMOUNT
-- =========================================

CREATE TRIGGER trg_validate_payment
BEFORE INSERT ON PAYMENT
FOR EACH ROW
BEGIN

    IF NEW.amount <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Payment amount must be greater than zero';
    END IF;

END $$


-- =========================================
-- TRIGGER 2
-- VALIDATE CLASS ENROLMENT
-- =========================================

CREATE TRIGGER trg_validate_class_enrolment
BEFORE INSERT ON CLASS_ENROLMENT
FOR EACH ROW
BEGIN

    DECLARE v_active_subscription INT DEFAULT 0;
    DECLARE v_capacity INT DEFAULT 0;
    DECLARE v_enrolled INT DEFAULT 0;

    SELECT COUNT(*)
    INTO v_active_subscription
    FROM SUBSCRIPTION
    WHERE member_id = NEW.member_id
    AND status = 'Active'
    AND CURDATE() BETWEEN start_date AND end_date;

    IF v_active_subscription = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Member does not have an active subscription';
    END IF;

    SELECT capacity
    INTO v_capacity
    FROM FITNESS_CLASS
    WHERE class_id = NEW.class_id;

    SELECT COUNT(*)
    INTO v_enrolled
    FROM CLASS_ENROLMENT
    WHERE class_id = NEW.class_id
    AND status IN ('Enrolled', 'Attended');

    IF v_enrolled >= v_capacity THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Fitness class is already full';
    END IF;

END $$


-- =========================================
-- CURSOR 1
-- DISPLAY ALL MEMBERS USING CURSOR
-- =========================================

CREATE PROCEDURE sp_cursor_display_members()
BEGIN

    DECLARE v_finished INT DEFAULT 0;
    DECLARE v_member_id VARCHAR(10);
    DECLARE v_name VARCHAR(100);

    DECLARE member_cursor CURSOR FOR
    SELECT
        member_id,
        CONCAT(first_name, ' ', last_name)
    FROM MEMBER;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
    SET v_finished = 1;

    OPEN member_cursor;

    member_loop: LOOP

        FETCH member_cursor
        INTO v_member_id, v_name;

        IF v_finished = 1 THEN
            LEAVE member_loop;
        END IF;

        SELECT
            v_member_id AS Member_ID,
            v_name AS Member_Name;

    END LOOP;

    CLOSE member_cursor;

END $$


-- =========================================
-- CURSOR 2
-- DISPLAY MEMBER SUBSCRIPTION DETAILS
-- =========================================

CREATE PROCEDURE sp_cursor_subscription_details()
BEGIN

    DECLARE v_finished INT DEFAULT 0;
    DECLARE v_member_id VARCHAR(10);
    DECLARE v_subscription_id VARCHAR(10);
    DECLARE v_status VARCHAR(20);

    DECLARE subscription_cursor CURSOR FOR
    SELECT
        member_id,
        subscription_id,
        status
    FROM SUBSCRIPTION;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
    SET v_finished = 1;

    OPEN subscription_cursor;

    subscription_loop: LOOP

        FETCH subscription_cursor
        INTO v_member_id, v_subscription_id, v_status;

        IF v_finished = 1 THEN
            LEAVE subscription_loop;
        END IF;

        SELECT
            v_member_id AS Member_ID,
            v_subscription_id AS Subscription_ID,
            v_status AS Subscription_Status;

    END LOOP;

    CLOSE subscription_cursor;

END $$


DELIMITER ;


-- =========================================
-- EXECUTE STORED PROCEDURES
-- =========================================

CALL sp_display_members();


-- Member M002 has an active subscription.
-- Member M002 is not already enrolled in C001.

CALL sp_enrol_member_in_class('M002', 'C001');


-- =========================================
-- EXECUTE FUNCTIONS
-- =========================================

SELECT fn_calculate_bmi('M001') AS Member_BMI;

SELECT fn_total_member_payment('M002') AS Total_Payment;


-- =========================================
-- EXECUTE CURSORS
-- =========================================

CALL sp_cursor_display_members();

CALL sp_cursor_subscription_details();


-- =========================================
-- TEST TRIGGER 1
-- =========================================

-- This should generate an error because amount is negative.

-- INSERT INTO PAYMENT VALUES
-- ('PAY999', 'SUB002', CURDATE(), -500, 'UPI', 'Completed');


-- =========================================
-- VERIFY TRIGGERS
-- =========================================

SHOW TRIGGERS;


-- =========================================
-- VERIFY PROCEDURES
-- =========================================

SHOW PROCEDURE STATUS
WHERE Db = 'GymFitnessDB';


-- =========================================
-- VERIFY FUNCTIONS
-- =========================================

SHOW FUNCTION STATUS
WHERE Db = 'GymFitnessDB';


-- =========================================
-- FINAL DATABASE VERIFICATION
-- =========================================

SELECT * FROM MEMBER;

SELECT * FROM SUBSCRIPTION;

SELECT * FROM PAYMENT;

SELECT * FROM FITNESS_CLASS;

SELECT * FROM CLASS_ENROLMENT;