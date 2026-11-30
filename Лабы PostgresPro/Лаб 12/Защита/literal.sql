CREATE OR REPLACE FUNCTION find_books_unsafe(p_title text)
RETURNS TABLE(book_id integer, title text)
LANGUAGE plpgsql
AS $$
DECLARE
    v_sql text;
BEGIN
    v_sql := 'SELECT book_id, title FROM books WHERE title = ''' || p_title || '''';
    RETURN QUERY EXECUTE v_sql;
END
$$;

CREATE OR REPLACE FUNCTION find_books_safe(p_title text)
RETURNS TABLE(book_id integer, title text)
LANGUAGE plpgsql
AS $$
DECLARE
    v_sql text;
BEGIN
    v_sql := 'SELECT book_id, title FROM books WHERE title = $1';
    RETURN QUERY EXECUTE v_sql USING p_title;
END
$$;