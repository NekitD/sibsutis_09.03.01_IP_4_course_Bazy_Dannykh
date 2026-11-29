CREATE OR REPLACE FUNCTION cutstrw(str text, len integer) RETURNS text
AS $$
DECLARE

    cut_len integer;
    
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

    cut_len := len - 3;

    IF SUBSTRING(str FROM cut_len + 1 FOR 1) <> ' ' THEN
        cut_len := LENGTH(REGEXP_REPLACE(LEFT(str, cut_len), '\s+\S*$', ''));
    END IF;

    IF cut_len <= 0 THEN
        RETURN LEFT(str, len - 3) || '...';
    END IF;

    RETURN RTRIM(left(str, cut_len)) || '...';
END
$$ LANGUAGE plpgsql IMMUTABLE;