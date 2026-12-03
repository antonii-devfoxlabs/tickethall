-- migrate:up
ALTER TABLE orders
  ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY;
SELECT setval(pg_get_serial_sequence('orders', 'id'), max(id))
FROM orders;

-- migrate:down
ALTER TABLE orders
  ALTER COLUMN id DROP IDENTITY;
