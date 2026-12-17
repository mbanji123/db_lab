DELIMITER //
CREATE PROCEDURE e12_practice(IN p_grade DECIMAL(5,2))
BEGIN
    DECLARE added, changed, removed INT;
    DECLARE first_grade, last_grade DECIMAL(5,2);

    INSERT INTO scores (sid, cid, score) VALUES (1, 102, p_grade);
    SET added = ROW_COUNT();
    SELECT score INTO first_grade FROM scores
    WHERE sid = 1 AND cid = 102;

    UPDATE scores SET score = 88.00 WHERE sid = 1 AND cid = 102;
    SET changed = ROW_COUNT();
    SELECT score INTO last_grade FROM scores
    WHERE sid = 1 AND cid = 102;

    DELETE FROM scores WHERE sid = 1 AND cid = 102;
    SET removed = ROW_COUNT();
    SELECT added, first_grade, changed, last_grade, removed;
END //
DELIMITER ;