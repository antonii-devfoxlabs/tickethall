// Lesson 5.4: cancel a paid order and refund it, both or neither.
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
const orderId = await terminal.question("Order: ");
const reason = await terminal.question("Reason: ");
terminal.close();

const cancel = `
  UPDATE orders SET status = 'cancelled'
  WHERE id = $1 AND status = 'paid'
  RETURNING total
`;
const refund = `
  INSERT INTO refunds (order_id, amount, reason)
  VALUES ($1, $2, $3)
`;

const client = new pg.Client({ connectionString: databaseUrl });
await client.connect();
try {
  await client.query("BEGIN");
  const result = await client.query(cancel, [orderId]);
  if (result.rows.length === 0) {
    throw new Error(`Order ${orderId} is not a paid order`);
  }
  const total = result.rows[0].total;
  await client.query(refund, [orderId, total, reason]);
  await client.query("COMMIT");
  console.log(`Order ${orderId} cancelled, ${total} refunded`);
} catch (error) {
  await client.query("ROLLBACK");
  throw error;
} finally {
  await client.end();
}
