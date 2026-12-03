// Lesson 7.5: after its two files, the Late Jazz Session takes sign-ups
// from 23:00, two events have free sign-up slots, and only the Poetry
// Slam has rules. A wrong count stops the run.
const expected = [
  ['the jam session from 23:00', { _id: 8, 'sign_up.opens': '23:00' }, 1],
  ['free sign-up slots', { 'sign_up.slots': { $gt: 0 } }, 2],
  ['three minutes a poem', { _id: 9, 'rules.minutes': 3 }, 1],
  ['rules anywhere', { rules: { $exists: true } }, 1]
]

for (const [what, filter, count] of expected) {
  const found = db.event_details.countDocuments(filter)
  if (found !== count) {
    throw new Error(`${what}: found ${found}, expected ${count}`)
  }
}
