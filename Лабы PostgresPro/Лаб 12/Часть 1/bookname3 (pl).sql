CREATE OR REPLACE FUNCTION book_name(p_book_id integer, p_title text)
RETURNS text
LANGUAGE plpgsql
STABLE
AS $$
DECLARE
    v_authors text := '';
    v_count integer := 0;
    v_name text;
    cur_authors CURSOR FOR
        SELECT author_name(a.last_name, a.first_name, a.middle_name)
        FROM authorship au
        LEFT JOIN authors a ON a.author_id = au.author_id
        WHERE au.book_id = p_book_id
        ORDER BY au.seq_num;
BEGIN
    OPEN cur_authors;
    LOOP
        FETCH cur_authors INTO v_name;
        EXIT WHEN NOT FOUND;

        v_count := v_count + 1;

        IF v_count <= 2 THEN
            IF v_count > 1 THEN
                v_authors := v_authors || ', ';
            END IF;
            v_authors := v_authors || v_name;
        ELSE
            v_authors := v_authors || ' и др.';
            EXIT;
        END IF;
    END LOOP;
    CLOSE cur_authors;

    IF v_count = 0 THEN
        v_authors := 'Автор неизвестен';
    END IF;

    RETURN cutstrw(p_title, 45) || '. ' || v_authors;
END
$$;