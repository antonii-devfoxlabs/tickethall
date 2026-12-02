-- expect: null value in column "city"
-- Lesson 2.6, project step: a venue with no city.
INSERT INTO venues (id, name, capacity)
VALUES (4, 'Fado Corner', 80);
