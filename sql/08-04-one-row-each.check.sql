-- Lesson 8.4: each change touched its one row and nothing else.
-- Lists every row that is wrong, so it must find none.
SELECT 'venue ' || id AS wrong_row
FROM venues
WHERE (id = 2 AND capacity <> 400) OR (id = 4 AND capacity <> 180)
UNION ALL
SELECT 'Fay is still waiting for event 1'
WHERE EXISTS (SELECT 1 FROM waitlist_entries
              WHERE email = 'fay@example.com' AND event_id = 1)
UNION ALL
SELECT 'Fay left the waitlist of event 2'
WHERE NOT EXISTS (SELECT 1 FROM waitlist_entries
                  WHERE email = 'fay@example.com' AND event_id = 2);
