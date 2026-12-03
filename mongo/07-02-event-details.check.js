// Lesson 7.2: after its two files, the open mic opens at 19:00 with 8
// free slots, the Poetry Slam has no judges, the Tango Evening is for
// 18 and over, and the newsletter's query finds its three events. A
// wrong count stops the run.
const expected = [
  ['the open mic at 19:00', { _id: 5, 'sign_up.opens': '19:00' }, 1],
  ['8 free slots at the open mic', { _id: 5, 'sign_up.slots': 8 }, 1],
  ['judges anywhere', { judges: { $exists: true } }, 0],
  ['the Tango Evening for 18 and over', { _id: 7, min_age: 18 }, 1],
  ['events a 17-year-old can book', {
    $or: [{ min_age: { $lt: 18 } }, { min_age: { $exists: false } }]
  }, 6],
  ['the newsletter', {
    $or: [{ lineup: 'drums' }, { sign_up: { $exists: true } }]
  }, 3]
]

for (const [what, filter, count] of expected) {
  const found = db.event_details.countDocuments(filter)
  if (found !== count) {
    throw new Error(`${what}: found ${found}, expected ${count}`)
  }
}

const newsletter = db.event_details.find(
  { $or: [{ lineup: 'drums' }, { sign_up: { $exists: true } }] },
  { name: 1, _id: 0 }
).sort({ name: 1 }).toArray().map((event) => event.name).join(', ')
if (newsletter !== 'Harbour Jazz Trio, Late Jazz Session, Open Mic Night') {
  throw new Error(`newsletter order: ${newsletter}`)
}
