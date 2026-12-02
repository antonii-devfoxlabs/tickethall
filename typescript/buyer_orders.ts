// Lesson 5.2, Your turn: one buyer's orders, with the email as a parameter.
import pg from "pg";

const databaseUrl = process.env.DATABASE_URL;
if (databaseUrl === undefined) {
  console.error("DATABASE_URL is not set: use --env-file with your .env");
  process.exit(1);
}
const email = process.argv[2];
if (email === undefined) {
  console.error("Give an email: buyer_orders.ts ana@example.com");
  process.exit(1);
}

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
