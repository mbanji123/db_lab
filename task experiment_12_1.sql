DROP PROCEDURE IF EXISTS e12_lookup_book;

DELIMITER $$

CREATE PROCEDURE e12_lookup_book(IN p_book_id INT)
BEGIN
    DECLARE v_found INT DEFAULT 0;

    SELECT COUNT(*) INTO v_found
    FROM books
    WHERE book_id = p_book_id;

    IF v_found > 0 THEN
        SELECT book_id, title, isbn, price, stock
        FROM books
        WHERE book_id = p_book_id;
    ELSE
        SELECT p_book_id AS book_id,
               'Book not found' AS message;
    END IF;
END $$

DELIMITER ;