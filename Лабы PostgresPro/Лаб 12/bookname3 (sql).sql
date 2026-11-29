CREATE OR REPLACE FUNCTION book_name(p_book_id integer, p_title text) RETURNS text
LANGUAGE sql
STABLE
RETURN
    cutstrw(p_title, 45) || '. ' || COALESCE(
        (
            SELECT
                CASE
                    WHEN COUNT(*) <= 2 THEN
                        string_agg(author_name(a.last_name, a.first_name, a.middle_name),
                                   ', ' ORDER BY au.seq_num)
                    ELSE
                        (SELECT string_agg(author_name(a2.last_name, a2.first_name, a2.middle_name),', ' ORDER BY au2.seq_num)
                           FROM authorship au2
                           LEFT JOIN authors a2 ON a2.author_id = au2.author_id
                          WHERE au2.book_id = p_book_id
                            AND au2.seq_num IN (SELECT seq_num FROM authorship WHERE book_id = p_book_id ORDER BY seq_num LIMIT 2)
                        ) || ' и др.'
                END
            FROM authorship au
            LEFT JOIN authors a ON a.author_id = au.author_id
            WHERE au.book_id = p_book_id
        ),
        'Автор неизвестен'
    );