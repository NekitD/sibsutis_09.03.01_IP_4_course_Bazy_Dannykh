CREATE OR REPLACE FUNCTION sort_books_unsafe(p_column text)
RETURNS TABLE(book_id integer, title text)
LANGUAGE plpgsql
AS $$
DECLARE
    v_sql text;
BEGIN
    v_sql := 'SELECT book_id, title FROM books ORDER BY ' || p_column;
    RETURN QUERY EXECUTE v_sql;
END
$$;


CREATE OR REPLACE FUNCTION sort_books_safe(p_column text)
RETURNS TABLE(book_id integer, title text)
LANGUAGE plpgsql
AS $$
DECLARE
    v_sql text;
BEGIN
    v_sql := format('SELECT book_id, title FROM books ORDER BY %I', p_column);
    RETURN QUERY EXECUTE v_sql;
END
$$;