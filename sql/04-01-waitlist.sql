-- Lesson 4.1, your turn: the waiting list of a sold-out event.
\set ON_ERROR_STOP on

CREATE TABLE waitlist_entries (
  id integer PRIMARY KEY,
  event_id integer NOT NULL REFERENCES events (id),
  email text NOT NULL,
  joined_at timestamptz NOT NULL DEFAULT now(),
  UNIQUE (event_id, email)
);

INSERT INTO waitlist_entries (id, event_id, email, joined_at)
VALUES
  (1, 1, 'fay@example.com', '2027-04-20 09:15+01'),
  (2, 1, 'gus@example.com', '2027-04-20 08:40+01'),
  (3, 2, 'fay@example.com', '2027-04-21 18:05+01');
