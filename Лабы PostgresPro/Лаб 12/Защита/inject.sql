SELECT * FROM find_books_unsafe($$ ' OR '1'='1 $$);
-- SELECT book_id, title FROM books WHERE title = '' OR '1'='1'

SELECT * FROM sort_books_unsafe('title; DROP TABLE books;');

