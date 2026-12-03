// Lesson 5.5: place an order for one or more seats, all or nothing.
import { createInterface } from "node:readline/promises";

import pg from "pg";

const databaseUrl = process.env.DATABASE_URL;
if (databaseUrl === undefined) {
  console.error("DATABASE_URL is not set: use --env-file with your .env");
  process.exit(1);
}

const terminal = createInterface({
  input: process.stdin,
  output: process.stdout,
});
const email = await terminal.question("Email: ");
const seatsText = await terminal.question("Seats: ");
terminal.close();
const seats = seatsText.split(",").map((seat) => seat.trim());

const newOrder = `
  INSERT INTO orders (buyer_email, status, total)
  VALUES ($1, 'paid', 0)
  RETURNING id
`;
const addTicket = `
  INSERT INTO order_items (order_id, seat_id, price)
  SELECT $1, seats.id, events.price
  FROM seats
  JOIN events ON events.id = seats.event_id
  WHERE seats.id = $2
    AND NOT EXISTS (
      SELECT 1
      FROM order_items
      JOIN orders ON orders.id = order_items.order_id
      WHERE order_items.seat_id = seats.id
        AND orders.status = 'paid'
    )
  RETURNING seat_id
`;
const setTotal = `
  UPDATE orders
  SET total = (
    SELECT SUM(price)
    FROM order_items
    WHERE order_items.order_id = orders.id
  )
  WHERE id = $1
  RETURNING total
`;

const client = new pg.Client({ connectionString: databaseUrl });
await client.connect();
try {
  await client.query("BEGIN");
  const order = await client.query(newOrder, [email]);
  const orderId = order.rows[0].id;
  for (const seat of seats) {
    const ticket = await client.query(addTicket, [orderId, seat]);
    if (ticket.rows.length === 0) {
      throw new Error(`Seat ${seat} is sold or does not exist`);
    }
  }
  const result = await client.query(setTotal, [orderId]);
  await client.query("COMMIT");
  console.log(`Order ${orderId} placed, total ${result.rows[0].total}`);
} catch (error) {
  await client.query("ROLLBACK");
  throw error;
} finally {
  await client.end();
}
