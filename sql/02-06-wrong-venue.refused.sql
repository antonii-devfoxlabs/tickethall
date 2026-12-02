-- expect: null value in column "name"
-- Lesson 2.6, project step: a venue with no name.
INSERT INTO venues (id, city, capacity)
VALUES (4, 'Porto', 80);
