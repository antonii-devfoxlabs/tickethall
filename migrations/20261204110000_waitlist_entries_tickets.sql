-- migrate:up
ALTER TABLE waitlist_entries
  ADD COLUMN tickets integer NOT NULL DEFAULT 1 CHECK (tickets > 0);

-- migrate:down
ALTER TABLE waitlist_entries
  DROP COLUMN tickets;
