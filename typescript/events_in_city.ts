// Lesson 5.2: the events in one city, with the city as a parameter.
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
  SELECT events.name, events.price
  FROM events JOIN venues ON venues.id = events.venue_id
  WHERE venues.city = $1 ORDER BY events.starts_at
`;

const client = new pg.Client({ connectionString: databaseUrl });
await client.connect();
const result = await client.query(query, [city]);
await client.end();

for (const row of result.rows) {
  console.log(row);
}
