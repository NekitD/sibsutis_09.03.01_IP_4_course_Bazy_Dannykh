
CREATE OR REPLACE FUNCTION book_name(p_book_id integer, p_title text) RETURNS text
LANGUAGE sql
STABLE
RETURN
cutstrw(p_title, 45) || '. ' || COALESCE(
   (
   	SELECT string_agg(author_name(authors.last_name, authors.first_name, authors.middle_name), ', ' ORDER BY authorship.seq_num)
        FROM authorship LEFT JOIN authors ON authors.author_id = authorship.author_id
        WHERE authorship.book_id = p_book_id
   ), 
   'Автор неизвестен'
);

