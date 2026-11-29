CREATE OR REPLACE FUNCTION cutstr(str text, len integer) RETURNS text
AS $$
BEGIN
    IF str IS NULL OR len IS NULL OR len <= 0 THEN

        RETURN str;

    END IF;

    IF LENGTH(str) <= len THEN

        RETURN str;
    END IF;

    IF len <= 3 THEN
        RETURN LEFT(str, len);
    END IF;

    RETURN LEFT(str, len - 3) || '...';
END
$$ LANGUAGE plpgsql IMMUTABLE;