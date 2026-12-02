-- Buyers now pick a whole, half or quarter, and listing stock is counted in quarters
-- (a whole takes 4, a half 2, a quarter 1). Rows from before this have no size and
-- count as one unit, as they did when they were made.
ALTER TABLE reservations ADD COLUMN size TEXT CHECK (size IS NULL OR size IN ('whole', 'half', 'quarter'));
