// Lesson 7.5: an event's page, from Redis while it lasts, built anew
// from PostgreSQL and MongoDB when it is gone.
import { createInterface } from "node:readline/promises";

import { MongoClient } from "mongodb";
import pg from "pg";
import { createClient } from "redis";

const PAGE_LIFETIME = 300; // seconds

const databaseUrl = process.env.DATABASE_URL;
const mongoUrl = process.env.MONGO_URL;
const redisUrl = process.env.REDIS_URL;
if (!databaseUrl || !mongoUrl || !redisUrl) {
  console.error("A URL is not set: use --env-file with your .env");
  process.exit(1);
}

const terminal = createInterface({
  input: process.stdin,
  output: process.stdout,
});
const eventId = Number(await terminal.question("Event id: "));
terminal.close();
const key = `event:${eventId}:page`;

const cache = createClient({ url: redisUrl });
await cache.connect();
const cached = await cache.get(key);
if (cached !== null) {
  console.log(`Cache hit: ${await cache.ttl(key)} seconds left`);
  console.log(cached);
  await cache.close();
  process.exit(0);
}

const client = new pg.Client({ connectionString: databaseUrl });
await client.connect();
const result = await client.query(
  "SELECT name, price FROM events WHERE id = $1",
  [eventId],
);
await client.end();
if (result.rows.length === 0) {
  console.error(`No event ${eventId}`);
  await cache.close();
  process.exit(1);
}
const { name, price } = result.rows[0];

const mongo = new MongoClient(mongoUrl);
const details =
  (await mongo
    .db("tickethall")
    .collection("event_details")
    .findOne({ _id: eventId })) ?? {};
await mongo.close();

const parts = [`<h1>${name}</h1>`, `<p>${price}</p>`];
if ("lineup" in details) {
  parts.push(`<p>Line-up: ${details.lineup.join(", ")}</p>`);
}
if ("min_age" in details) {
  parts.push(`<p>Age ${details.min_age} and over</p>`);
}
if ("sign_up" in details) {
  const signUp = details.sign_up;
  parts.push(`<p>Sign-up from ${signUp.opens}, ${signUp.slots} slots</p>`);
}
const page = parts.join("");

await cache.set(key, page, {
  expiration: { type: "EX", value: PAGE_LIFETIME },
});
await cache.close();
console.log("Cache miss: built from PostgreSQL and MongoDB");
console.log(page);
