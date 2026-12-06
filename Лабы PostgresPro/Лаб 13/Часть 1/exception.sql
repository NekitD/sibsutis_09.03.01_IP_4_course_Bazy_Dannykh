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
    RETURN result;
EXCEPTION 
    WHEN unique_violation THEN 
	    RAISE NOTICE 'ОШИБКА: Одного автора нельзя ввести дважды';
    WHEN OTHERS THEN 
	    RAISE NOTICE 'Неизвестная ошибка';
END
$$;