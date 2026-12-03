// Lesson 5.3, Your turn: one buyer's orders, with the query builder.
import { createInterface } from "node:readline/promises";

import { asc, eq } from "drizzle-orm";
import { drizzle } from "drizzle-orm/node-postgres";

import { orders } from "./tables.ts";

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

const db = drizzle(databaseUrl, { logger: true });

const rows = await db
  .select({ id: orders.id, status: orders.status, total: orders.total })
  .from(orders)
  .where(eq(orders.buyerEmail, email))
  .orderBy(asc(orders.id));
await db.$client.end();

for (const row of rows) {
  console.log(row);
}
