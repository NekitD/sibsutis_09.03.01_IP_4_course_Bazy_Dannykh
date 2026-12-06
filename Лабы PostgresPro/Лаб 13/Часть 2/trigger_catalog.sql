CREATE OR REPLACE FUNCTION catalog_update() RETURNS trigger
LANGUAGE plpgsql
AS $$
DECLARE
    v_diff integer;
BEGIN
    v_diff := OLD.onhand_qty - NEW.onhand_qty;
    IF v_diff = 0 THEN
        RETURN NEW;
    END IF;

    BEGIN
        INSERT INTO operations (book_id, qty_change, date_created)
        VALUES (OLD.book_id, v_diff, NOW());
    EXCEPTION
        WHEN check_violation THEN
            RAISE EXCEPTION 'Недостаточно книг в наличии.';
    END;

    RETURN NEW;
END
$$;

CREATE OR REPLACE TRIGGER trigger_catalog_update
INSTEAD OF UPDATE ON catalog_v
FOR EACH ROW
EXECUTE FUNCTION catalog_update();