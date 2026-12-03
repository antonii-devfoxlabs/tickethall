-- migrate:up
CREATE INDEX events_starts_at_idx ON events (starts_at);

-- migrate:down
DROP INDEX events_starts_at_idx;
