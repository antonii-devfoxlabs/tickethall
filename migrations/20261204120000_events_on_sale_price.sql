-- migrate:up
ALTER TABLE events
  ADD CONSTRAINT events_on_sale_price_check
  CHECK (price IS NOT NULL OR NOT on_sale);

-- migrate:down
ALTER TABLE events
  DROP CONSTRAINT events_on_sale_price_check;
