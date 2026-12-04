-- Lesson 8.4: Rua Stage now holds 400 people. The lesson's example
-- AI answer had WHERE city = 'Porto', which picks Ponte Club too. By
-- its id, the WHERE picks one venue. Run it inside BEGIN READ WRITE,
-- and COMMIT only after UPDATE 1.
UPDATE venues SET capacity = 400
WHERE id = 2
RETURNING id, name, capacity;
