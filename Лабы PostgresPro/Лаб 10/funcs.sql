

CREATE OR REPLACE FUNCTION author_name(last_name text, first_name text, middle_name text) RETURNS text
LANGUAGE sql
STABLE
RETURN last_name || ' ' || SUBSTRING(first_name, 1, 1) || '. ' || COALESCE(SUBSTRING(middle_name, 1, 1) || '.', '');



CREATE OR REPLACE FUNCTION book_name(p_book_id integer, p_title text) RETURNS text
LANGUAGE sql
STABLE
RETURN
p_title || '. ' || COALESCE(
   (
   	SELECT string_agg(author_name(authors.last_name, authors.first_name, authors.middle_name), ', ' ORDER BY authorship.seq_num)
        FROM authorship LEFT JOIN authors ON authors.author_id = authorship.author_id
        WHERE authorship.book_id = p_book_id
   ), 
   'Автор неизвестен'
);



