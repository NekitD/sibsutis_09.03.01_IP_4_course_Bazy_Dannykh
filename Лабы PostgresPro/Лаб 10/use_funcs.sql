

DROP VIEW IF EXISTS operations_v;
CREATE VIEW operations_v AS (
SELECT operation_id, book_id, qty_change, date_created FROM operations);



DROP VIEW IF EXISTS catalog_v;
CREATE VIEW catalog_v AS (
SELECT book_name(book_id, title) AS display_name FROM books);



DROP VIEW IF EXISTS authors_v;
CREATE VIEW authors_v AS (
SELECT author_name(last_name, first_name, middle_name) AS display_name FROM authors);



