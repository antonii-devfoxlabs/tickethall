-- Lesson 8.1: Cais Garden's manager confirmed it holds 150 people.
-- Run it inside BEGIN READ WRITE, and COMMIT only after UPDATE 1.
UPDATE venues SET capacity = 150
WHERE id = 3
RETURNING id, name, capacity;
