DROP INDEX IF EXISTS authors_unique_name_idx; 

CREATE UNIQUE INDEX authors_unique_name_idx 
ON authors (
    last_name, 
    first_name, 
    COALESCE(middle_name, '')
);