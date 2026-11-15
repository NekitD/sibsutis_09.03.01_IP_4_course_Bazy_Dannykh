
CREATE OR REPLACE PROCEDURE drop_duplicates()
LANGUAGE sql
BEGIN ATOMIC 
    WITH ranked AS (
        SELECT 
            author_id, 
            FIRST_VALUE(author_id) OVER (
                PARTITION BY last_name, first_name, middle_name 
                ORDER BY author_id
            ) AS main_author_id,
            ROW_NUMBER() OVER (
                PARTITION BY last_name, first_name, middle_name 
                ORDER BY author_id
            ) AS rn
        FROM authors
    )
    UPDATE authorship a
    SET author_id = r.main_author_id
    FROM ranked r
    WHERE a.author_id = r.author_id AND r.rn > 1
    AND NOT EXISTS (
        SELECT 1 FROM authorship a2 
        WHERE a2.book_id = a.book_id AND a2.author_id = r.main_author_id
    );

    WITH ranked AS (
        SELECT 
            author_id, 
            ROW_NUMBER() OVER (
                PARTITION BY last_name, first_name, middle_name 
                ORDER BY author_id
            ) AS rn 
        FROM authors
    )
    DELETE FROM authors 
    WHERE author_id IN (
        SELECT author_id FROM ranked WHERE rn > 1
    );
END;