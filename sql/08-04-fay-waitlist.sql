-- Lesson 8.4, Your turn: Fay bought a ticket for the Lumen Quartet,
-- so she leaves that event's waitlist, and only that one. Run it
-- inside BEGIN READ WRITE, and COMMIT only after DELETE 1.
DELETE FROM waitlist_entries
WHERE email = 'fay@example.com' AND event_id = 1
RETURNING id, event_id, email;
