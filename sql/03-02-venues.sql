-- Lesson 3.2: a new venue that has no events yet.
\set ON_ERROR_STOP on

INSERT INTO venues (id, name, city, capacity)
VALUES (4, 'Ponte Club', 'Porto', 180);
