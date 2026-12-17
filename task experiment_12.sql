USE library_lab;

DROP PROCEDURE IF EXISTS e12_book_cursor;

DELIMITER $$

CREATE PROCEDURE e12_book_cursor()
BEGIN
    DECLARE v_done BOOLEAN DEFAULT FALSE;
    DECLARE v_stock INT;
    DECLARE v_total_books INT DEFAULT 0;
    DECLARE v_total_stock INT DEFAULT 0;

    DECLARE book_cursor CURSOR FOR
        SELECT stock FROM books;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET v_done = TRUE;

    OPEN book_cursor;

    read_loop: LOOP
        FETCH book_cursor INTO v_stock;

        IF v_done THEN
            LEAVE read_loop;
        END IF;

        SET v_total_books = v_total_books + 1;
        SET v_total_stock = v_total_stock + v_stock;
    END LOOP;

    CLOSE book_cursor;

    SELECT
        v_total_books AS total_book_titles,
        v_total_stock AS total_copies;
END $$

DELIMITER ;