// Lesson 5.2, Your turn: one buyer's orders, with the email as a parameter.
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
terminal.close();

const query = `
  SELECT id, status, total
  FROM orders
  WHERE buyer_email = $1 ORDER BY id
`;

const client = new pg.Client({ connectionString: databaseUrl });
await client.connect();
const result = await client.query(query, [email]);
await client.end();

for (const row of result.rows) {
  console.log(row);
}
