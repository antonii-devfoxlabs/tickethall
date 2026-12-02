-- Lesson 4.3, project step: promo codes and the events they work for.
\set ON_ERROR_STOP on

CREATE TABLE promo_codes (
  id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  code text NOT NULL UNIQUE,
  discount numeric(8, 2) NOT NULL CHECK (discount > 0),
  valid_until timestamptz NOT NULL
);

CREATE TABLE promo_code_events (
  promo_code_id integer
    REFERENCES promo_codes (id) ON DELETE CASCADE,
  event_id integer REFERENCES events (id),
  PRIMARY KEY (promo_code_id, event_id)
);

INSERT INTO promo_codes (code, discount, valid_until)
VALUES
  ('SPRING', 3.30, '2027-05-01 00:00+01'),
  ('JAZZ', 4.20, '2027-06-01 00:00+01');

INSERT INTO promo_code_events (promo_code_id, event_id)
VALUES
  ((SELECT id FROM promo_codes WHERE code = 'SPRING'), 1),
  ((SELECT id FROM promo_codes WHERE code = 'SPRING'), 2),
  ((SELECT id FROM promo_codes WHERE code = 'JAZZ'), 3),
  ((SELECT id FROM promo_codes WHERE code = 'JAZZ'), 8);
