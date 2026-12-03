// Lesson 5.3: Tickethall's venues and events, described for Drizzle.
import { relations } from "drizzle-orm";
import {
  integer,
  numeric,
  pgTable,
  text,
  timestamp,
} from "drizzle-orm/pg-core";

export const venues = pgTable("venues", {
  id: integer().primaryKey(),
  name: text().notNull(),
  city: text().notNull(),
});

export const events = pgTable("events", {
  id: integer().primaryKey(),
  name: text().notNull(),
  startsAt: timestamp("starts_at", { withTimezone: true }).notNull(),
  venueId: integer("venue_id")
    .notNull()
    .references(() => venues.id),
});

export const venuesRelations = relations(venues, ({ many }) => ({
  events: many(events),
}));

export const eventsRelations = relations(events, ({ one }) => ({
  venue: one(venues, { fields: [events.venueId], references: [venues.id] }),
}));

export const orders = pgTable("orders", {
  id: integer().primaryKey(),
  buyerEmail: text("buyer_email").notNull(),
  status: text().notNull(),
  total: numeric({ precision: 8, scale: 2 }).notNull(),
});
