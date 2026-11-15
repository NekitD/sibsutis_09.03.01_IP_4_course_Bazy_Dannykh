
CREATE OR REPLACE FUNCTION onhand_qty(book books) 
RETURNS integer 
LANGUAGE sql 
STABLE 
RETURN (
    SELECT COALESCE(SUM(qty_change), 0)
    FROM operations
    WHERE operations.book_id = book.book_id
);