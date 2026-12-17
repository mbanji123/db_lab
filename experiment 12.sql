USE score_lab;

DELIMITER //

CREATE PROCEDURE e12_lookup(IN p_sid INT)
BEGIN
    DECLARE v_name VARCHAR(40);
    DECLARE v_major VARCHAR(40);
    DECLARE v_found BOOLEAN DEFAULT TRUE;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET v_found = FALSE;

    SELECT sname, major INTO v_name, v_major
    FROM students WHERE sid = p_sid;

    IF v_found THEN
        SELECT p_sid AS sid, v_name AS student_name, v_major AS major;
    ELSE
        SELECT p_sid AS sid, 'Student not found' AS message;
    END IF;
END //

DELIMITER ;