-- Lesson 3.5, project step: seats, orders and the tickets in them.
\set ON_ERROR_STOP on

CREATE TABLE seats (
  id integer PRIMARY KEY,
  event_id integer NOT NULL REFERENCES events (id),
  label text NOT NULL,
  UNIQUE (event_id, label)
);

CREATE TABLE orders (
  id integer PRIMARY KEY,
  buyer_email text NOT NULL,
  status text NOT NULL CHECK (status IN ('paid', 'cancelled')),
  total numeric(8, 2) NOT NULL CHECK (total >= 0)
);

CREATE TABLE order_items (
  order_id integer REFERENCES orders (id) ON DELETE CASCADE,
  seat_id integer REFERENCES seats (id),
  price numeric(8, 2) NOT NULL CHECK (price >= 0),
  PRIMARY KEY (order_id, seat_id)
);

INSERT INTO seats (id, event_id, label)
VALUES
  (1, 1, 'A-11'),
  (2, 1, 'A-12'),
  (3, 1, 'A-13'),
  (4, 1, 'A-14'),
  (5, 2, 'B-1'),
  (6, 2, 'B-2'),
  (7, 2, 'B-3');

INSERT INTO orders (id, buyer_email, status, total)
VALUES
  (1, 'ana@example.com', 'paid', 70.00),
  (2, 'ben@example.com', 'paid', 18.50),
  (3, 'chen@example.com', 'cancelled', 35.00),
  (4, 'dara@example.com', 'paid', 35.00);

INSERT INTO order_items (order_id, seat_id, price)
VALUES
  (1, 1, 35.00),
  (1, 2, 35.00),
  (2, 5, 18.50),
  (3, 3, 35.00),
  (4, 3, 35.00);
