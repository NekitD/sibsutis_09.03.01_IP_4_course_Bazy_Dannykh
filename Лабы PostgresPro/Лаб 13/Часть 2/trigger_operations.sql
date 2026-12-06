CREATE OR REPLACE FUNCTION change_onhand_qty() RETURNS trigger
LANGUAGE plpgsql
AS $$
BEGIN
    IF TG_OP = 'INSERT' THEN
        UPDATE books SET onhand_qty = onhand_qty + NEW.qty_change 
        WHERE book_id = NEW.book_id;

    ELSIF TG_OP = 'DELETE' THEN
        UPDATE books SET onhand_qty = onhand_qty - OLD.qty_change
        WHERE book_id = OLD.book_id;

    ELSIF TG_OP = 'UPDATE' THEN
        IF NEW.book_id = OLD.book_id THEN
            UPDATE books SET onhand_qty = onhand_qty + (NEW.qty_change - OLD.qty_change)
            WHERE book_id = NEW.book_id;
        ELSE
            UPDATE books SET onhand_qty = onhand_qty - OLD.qty_change
            WHERE book_id = OLD.book_id;
            
            UPDATE books SET onhand_qty = onhand_qty + NEW.qty_change
            WHERE book_id = NEW.book_id;
        END IF;
    END IF;

    RETURN NULL;
END
$$;

CREATE TRIGGER trigger_onhand_qty
AFTER INSERT OR UPDATE OR DELETE ON operations
FOR EACH ROW
EXECUTE FUNCTION change_onhand_qty();