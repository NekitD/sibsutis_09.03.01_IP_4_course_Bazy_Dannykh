CREATE OR REPLACE FUNCTION add_book(title text, authors text[]) RETURNS integer
LANGUAGE plpgsql
AS $$
DECLARE
    result integer;
    i integer := 0;
    author_str text;
    parts text[];
    a_id integer;
BEGIN
    INSERT INTO books (title)
    VALUES (add_book.title)
    RETURNING book_id INTO result;

    IF authors IS NOT NULL THEN
        FOREACH author_str IN ARRAY authors LOOP
            author_str := btrim(author_str);
            CONTINUE WHEN author_str = '';

            parts := regexp_split_to_array(author_str, '\s+');

            SELECT author_id
              INTO a_id
              FROM authors
             WHERE last_name = parts[1]
               AND (array_length(parts, 1) IS NULL
                    OR parts[2] IS NULL
                    OR first_name LIKE left(parts[2], 1) || '%')
             ORDER BY author_id
             LIMIT 1;

            IF a_id IS NULL THEN
                INSERT INTO authors (last_name, first_name, middle_name)
                VALUES (
                    parts[1],
                    CASE WHEN array_length(parts, 1) >= 2 THEN left(parts[2], 1) ELSE NULL END,
                    CASE WHEN array_length(parts, 1) >= 3 THEN left(parts[3], 1) ELSE NULL END
                )
                RETURNING author_id INTO a_id;
            END IF;

            i := i + 1;
            INSERT INTO authorship (book_id, author_id, seq_num)
            VALUES (result, a_id, i);
        END LOOP;
    END IF;

    RETURN result;
END
$$;