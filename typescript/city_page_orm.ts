// Lesson 5.3: the same page, with Drizzle as an ORM.
import { createInterface } from "node:readline/promises";

import { asc, eq } from "drizzle-orm";
import { drizzle } from "drizzle-orm/node-postgres";

import * as tables from "./tables.ts";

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

const db = drizzle(databaseUrl, { schema: tables, logger: true });

const cityVenues = await db.query.venues.findMany({
  where: eq(tables.venues.city, city),
  orderBy: asc(tables.venues.name),
  with: { events: { orderBy: asc(tables.events.startsAt) } },
});
await db.$client.end();

for (const venue of cityVenues) {
  for (const event of venue.events) {
    console.log(venue.name, "|", event.name);
  }
}
