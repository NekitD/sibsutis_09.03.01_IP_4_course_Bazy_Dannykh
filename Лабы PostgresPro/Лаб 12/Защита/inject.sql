SELECT * FROM find_books_unsafe($$ ' OR '1'='1 $$);
-- SELECT book_id, title FROM books WHERE title = '' OR '1'='1'

SELECT * FROM find_books_unsafe($$ '; DROP TABLE books; -- $$);');

