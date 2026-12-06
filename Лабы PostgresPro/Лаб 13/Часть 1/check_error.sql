CREATE OR REPLACE FUNCTION add_book(title text, authors integer[]) RETURNS integer
LANGUAGE plpgsql
AS $$
DECLARE
    result integer;
    i integer := 0;
    a integer;
BEGIN
    INSERT INTO books (books.title) VALUES (add_book.title) RETURNING book_id INTO result;
    FOREACH a IN ARRAY add_book.authors LOOP
        i := i + 1;
        INSERT INTO authorship (book_id, author_id, seq_num)
        VALUES (result, a, i);
    END LOOP;
    RETURN result;
EXCEPTION 
    WHEN OTHERS THEN 
	    RAISE NOTICE 'ОШИБКА. SQLSTATE = %, SQLERRM = %', SQLSTATE, SQLERRM;
END
$$;

-- SQLSTATE = 23505 
-- SQLERRM = duplicate key value violates unique constraint "authorship_pkey"