-- expect: violates not-null constraint
-- Lesson 8.5: since the migration venues_capacity_not_null, a venue
-- cannot be saved without its capacity.
INSERT INTO venues (id, name, city) VALUES (5, 'Doca Hall', 'Lisbon');
