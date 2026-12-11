CREATE OR REPLACE FUNCTION get_catalog(
    author_name text,
    book_title text,
    in_stock boolean
)
RETURNS TABLE(
    book_id integer,
    display_name text,
    onhand_qty integer
)
LANGUAGE plpgsql
STABLE
AS $$
DECLARE
    v_sql text;
    v_conditions text[] := '{}';
    v_param1 text;
    v_param2 text;
    v_param_count integer := 0;
BEGIN
    IF book_title IS NOT NULL AND btrim(book_title) <> '' THEN
        v_param_count := v_param_count + 1;
        IF v_param_count = 1 THEN
            v_param1 := '%' || book_title || '%';
        ELSE
            v_param2 := '%' || book_title || '%';
        END IF;
        v_conditions := v_conditions || format('book_title ILIKE $%s', v_param_count);
    END IF;

    IF author_name IS NOT NULL AND btrim(author_name) <> '' THEN
        v_param_count := v_param_count + 1;
        IF v_param_count = 1 THEN
            v_param1 := '%' || author_name || '%';
        ELSE
            v_param2 := '%' || author_name || '%';
        END IF;
        v_conditions := v_conditions || format('authors_full ILIKE $%s', v_param_count);
    END IF;

    IF in_stock IS TRUE THEN
        v_conditions := v_conditions || 'onhand_qty > 0'::text;
    END IF;

    v_sql := 'SELECT book_id, display_name, onhand_qty FROM catalog_v';
    IF array_length(v_conditions, 1) IS NOT NULL THEN
        v_sql := v_sql || ' WHERE ' || array_to_string(v_conditions, ' AND ');
    END IF;

    IF v_param_count = 0 THEN
        RAISE LOG 'query: %', v_sql;
        RETURN QUERY EXECUTE v_sql;
    ELSIF v_param_count = 1 THEN
        RAISE LOG 'query: %; param1 = %', v_sql, v_param1;
        RETURN QUERY EXECUTE v_sql USING v_param1;
    ELSE
        RAISE LOG 'query: %; param1 = %, param2 = %', v_sql, v_param1, v_param2;
        RETURN QUERY EXECUTE v_sql USING v_param1, v_param2;
    END IF;
END
$$;