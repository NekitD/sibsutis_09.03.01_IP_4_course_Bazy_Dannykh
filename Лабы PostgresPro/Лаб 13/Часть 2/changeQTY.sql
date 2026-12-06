ALTER TABLE books ADD COLUMN onhand_qty INTEGER NOT NULL DEFAULT 0;
ALTER TABLE books ADD CONSTRAINT books_onhand_qty_nonnegative CHECK (onhand_qty >= 0);