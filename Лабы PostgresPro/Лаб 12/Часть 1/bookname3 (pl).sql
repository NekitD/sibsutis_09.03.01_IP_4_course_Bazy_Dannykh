CREATE OR REPLACE FUNCTION book_name(p_book_id integer, p_title text) RETURNS text
LANGUAGE plpgsql
STABLE
AS $$
DECLARE
    v_authors text;
    v_count   integer;
BEGIN
    SELECT COUNT(*) INTO v_count FROM authorship WHERE book_id = p_book_id;

    IF v_count = 0 THEN
        v_authors := 'Автор неизвестен';
    ELSIF v_count <= 2 THEN
        SELECT string_agg(author_name(a.last_name, a.first_name, a.middle_name),', ' ORDER BY au.seq_num) INTO v_authors
        FROM authorship au LEFT JOIN authors a ON a.author_id = au.author_id WHERE au.book_id = p_book_id;
    ELSE
        SELECT string_agg(author_name(a.last_name, a.first_name, a.middle_name),', ' ORDER BY au.seq_num) INTO v_authors
        FROM (SELECT author_id, seq_num FROM authorship WHERE book_id = p_book_id ORDER BY seq_num LIMIT 2) au
        LEFT JOIN authors a ON a.author_id = au.author_id;
        v_authors := v_authors || ' и др.';
    END IF;

    RETURN cutstrw(p_title, 45) || '. ' || v_authors;
END
$$;