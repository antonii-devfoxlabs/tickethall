// Lesson 5.1, Your turn: every venue and its city.
import pg from "pg";

const databaseUrl = process.env.DATABASE_URL;
if (databaseUrl === undefined) {
  console.error("DATABASE_URL is not set: use --env-file with your .env");
  process.exit(1);
}

const client = new pg.Client({ connectionString: databaseUrl });
await client.connect();
const result = await client.query(
  "SELECT name, city FROM venues ORDER BY name",
);
await client.end();

for (const row of result.rows) {
  console.log(row);
}
