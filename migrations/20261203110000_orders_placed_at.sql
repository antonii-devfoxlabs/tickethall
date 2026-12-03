-- migrate:up
ALTER TABLE orders
  ADD COLUMN placed_at timestamptz;
ALTER TABLE orders
  ALTER COLUMN placed_at SET DEFAULT now();

-- migrate:down
ALTER TABLE orders
  DROP COLUMN placed_at;
