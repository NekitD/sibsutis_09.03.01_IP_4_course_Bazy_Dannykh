CREATE OR REPLACE FUNCTION add_book(title text, authors integer[]) RETURNS integer
LANGUAGE plpgsql
SECURITY DEFINER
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
END
$$;

CREATE OR REPLACE FUNCTION add_author(last_name text, first_name text, middle_name text) RETURNS integer
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
DECLARE
    result integer;
BEGIN
    INSERT INTO authors (last_name, first_name, middle_name)
    VALUES (last_name, first_name, middle_name)
    RETURNING author_id INTO result;

    RETURN result;
END
$$;

CREATE OR REPLACE FUNCTION buy_book(book_id integer) RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
BEGIN
    INSERT INTO operations (book_id, qty_change) VALUES (book_id, -1);
END
$$;