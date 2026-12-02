-- Lesson 4.3: refunds, with a type chosen for every column.
\set ON_ERROR_STOP on

CREATE TABLE refunds (
  id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  order_id integer NOT NULL REFERENCES orders (id),
  amount numeric(8, 2) NOT NULL CHECK (amount > 0),
  reason text NOT NULL
    CHECK (reason IN ('event cancelled', 'buyer asked')),
  refunded_at timestamptz NOT NULL DEFAULT now()
);

INSERT INTO refunds (order_id, amount, reason, refunded_at)
VALUES (3, 35.00, 'buyer asked', '2027-04-10 09:30+01');
