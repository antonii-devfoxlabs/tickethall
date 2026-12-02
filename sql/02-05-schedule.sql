-- Lesson 2.5, Your turn: one event moves, one is cancelled.
-- Run it once: a second run moves the Tango Evening again.
\set ON_ERROR_STOP on

-- The Tango Evening starts one hour later and costs 2.50 more.
UPDATE events
SET starts_at = starts_at + interval '1 hour', price = price + 2.50
WHERE id = 7;

-- The Summer Choir is cancelled.
DELETE FROM events
WHERE id = 6;
