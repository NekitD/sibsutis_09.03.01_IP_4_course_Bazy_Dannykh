CREATE OR REPLACE FUNCTION buy_book(book_id integer) RETURNS void
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO operations (book_id, qty_change) VALUES (book_id, -1);
END
$$;