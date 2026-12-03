// Lesson 5.3: the same page, with Drizzle as a query builder.
import { createInterface } from "node:readline/promises";

import { asc, eq } from "drizzle-orm";
import { drizzle } from "drizzle-orm/node-postgres";

import { events, venues } from "./tables.ts";

const databaseUrl = process.env.DATABASE_URL;
if (databaseUrl === undefined) {
  console.error("DATABASE_URL is not set: use --env-file with your .env");
  process.exit(1);
}

const terminal = createInterface({
  input: process.stdin,
  output: process.stdout,
});
const city = await terminal.question("City: ");
terminal.close();

const db = drizzle(databaseUrl, { logger: true });

const rows = await db
  .select({ venue: venues.name, event: events.name })
  .from(venues)
  .innerJoin(events, eq(events.venueId, venues.id))
  .where(eq(venues.city, city))
  .orderBy(asc(venues.name), asc(events.startsAt));
await db.$client.end();

for (const row of rows) {
  console.log(row);
}
