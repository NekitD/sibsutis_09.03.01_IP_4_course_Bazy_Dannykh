DROP VIEW IF EXISTS catalog_v;

CREATE VIEW catalog_v AS
SELECT 
    books.book_id,
    book_name(books.book_id, books.title) AS display_name,   
    books.onhand_qty AS onhand_qty,
    books.title AS book_title,       
    (SELECT string_agg(authors.last_name || ' ' || authors.first_name || ' ' || authors.middle_name, ', ')
    FROM authorship LEFT JOIN authors ON authors.author_id = authorship.author_id
    WHERE authorship.book_id = books.book_id) AS authors_full
FROM books;