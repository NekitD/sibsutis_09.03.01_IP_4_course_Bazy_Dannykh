CREATE OR REPLACE FUNCTION add_author(last_name text, first_name text, middle_name text) RETURNS integer
LANGUAGE plpgsql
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