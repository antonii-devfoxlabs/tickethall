-- Lesson 4.1: the door staff of each venue.
\set ON_ERROR_STOP on

CREATE TABLE staff_members (
  id integer PRIMARY KEY,
  name text NOT NULL,
  email text NOT NULL UNIQUE
);

CREATE TABLE venue_staff_members (
  venue_id integer REFERENCES venues (id),
  staff_member_id integer
    REFERENCES staff_members (id) ON DELETE CASCADE,
  PRIMARY KEY (venue_id, staff_member_id)
);

INSERT INTO staff_members (id, name, email)
VALUES
  (1, 'Marta', 'marta@example.com'),
  (2, 'Tomas', 'tomas@example.com'),
  (3, 'Lena', 'lena@example.com');

INSERT INTO venue_staff_members (venue_id, staff_member_id)
VALUES
  (1, 1),
  (3, 1),
  (2, 2),
  (2, 3),
  (4, 3);
