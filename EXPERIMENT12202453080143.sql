USE score_lab;
SET @sid = 1;
SET @name = NULL, @major = NULL;
SELECT sname, major INTO @name, @major
FROM students WHERE sid = @sid;
SELECT @sid AS sid, @name AS student_name, @major AS major;
SET @sid = 999;
SELECT sname, major INTO @name, @major
FROM students WHERE sid = @sid;
SHOW WARNINGS;
SELECT @sid AS requested_id, @name AS old_name, @major AS old_major;
CALL e12_lookup(1);
CALL e12_lookup(999);

USE library_lab;

SET @book_id = 201;
SET @title = NULL;
SET @price = NULL;
SET @stock = NULL;

SELECT title, price, stock
INTO @title, @price, @stock
FROM books
WHERE book_id = @book_id;

SELECT
    @book_id AS book_id,
    @title AS title,
    @price AS price,
    @stock AS stock;

CALL e12_lookup_book(201);

CALL e12_lookup_book(999);
CALL e12_book_cursor();
