DELIMITER //
CREATE PROCEDURE e12_course(IN p_cid INT)
BEGIN
    DECLARE done BOOLEAN DEFAULT FALSE;
    DECLARE grade DECIMAL(5,2);
    DECLARE n INT DEFAULT 0;
    DECLARE graded INT DEFAULT 0;
    DECLARE points DECIMAL(12,2) DEFAULT 0;
    DECLARE cur CURSOR FOR
        SELECT score FROM scores WHERE cid = p_cid ORDER BY sid;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

    OPEN cur;
    read_scores: LOOP
        FETCH cur INTO grade;
        IF done THEN
            LEAVE read_scores;
        END IF;
        SET n = n + 1;
        IF grade IS NOT NULL THEN
            SET graded = graded + 1;
            SET points = points + grade;
        END IF;
    END LOOP;
    CLOSE cur;
    SELECT p_cid AS cid, n AS fetched_rows,
           graded AS graded_rows, points AS total_points;
END //
DELIMITER ;