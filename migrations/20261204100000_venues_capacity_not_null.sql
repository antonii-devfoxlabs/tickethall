-- migrate:up
ALTER TABLE venues
  ALTER COLUMN capacity SET NOT NULL;

-- migrate:down
ALTER TABLE venues
  ALTER COLUMN capacity DROP NOT NULL;
