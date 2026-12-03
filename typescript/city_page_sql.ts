// Lesson 5.3: one city's venues and events, in SQL you write yourself.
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
const city = await terminal.question("City: ");
terminal.close();

const query = `
  SELECT venues.name AS venue, events.name AS event
  FROM venues JOIN events ON events.venue_id = venues.id
  WHERE venues.city = $1
  ORDER BY venues.name, events.starts_at
`;

const client = new pg.Client({ connectionString: databaseUrl });
await client.connect();
const result = await client.query(query, [city]);
await client.end();

for (const row of result.rows) {
  console.log(row);
}
