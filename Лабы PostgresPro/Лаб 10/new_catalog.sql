

DROP VIEW IF EXISTS catalog_v;

CREATE VIEW catalog_v AS
SELECT 
    books.book_id,
    book_name(books.book_id, books.title) AS display_name,   
    onhand_qty(books) AS onhand_qty,
    books.title AS book_title,       
    (SELECT string_agg(authors.last_name || ' ' || authors.first_name || ' ' || authors.middle_name, ', ')
     FROM authorship LEFT JOIN authors ON authors.author_id = authorship.author_id
     WHERE authorship.book_id = books.book_id) AS authors_full
FROM books;


CREATE OR REPLACE FUNCTION get_catalog(
    author_name text, 
    book_title text, 
    in_stock boolean
) 
RETURNS TABLE(
    book_id integer, 
    display_name text, 
    onhand_qty integer
) 
LANGUAGE sql 
STABLE
BEGIN ATOMIC
SELECT 
    book_id, 
    display_name, 
    onhand_qty
FROM catalog_v
WHERE 
    (COALESCE(book_title, '') = '' OR catalog_v.book_title ILIKE '%' || book_title || '%')
    AND (COALESCE(author_name, '') = '' OR catalog_v.authors_full ILIKE '%' || author_name || '%')
    AND (in_stock IS NOT TRUE OR catalog_v.onhand_qty > 0);
END;