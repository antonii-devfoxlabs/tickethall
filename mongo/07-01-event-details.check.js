// Lesson 7.1: after its two files, event_details must hold eight
// documents, the concerts seated, the comedy for 18 and over, and
// an ID check only at the Poetry Slam. A wrong count stops the run.
const expected = [
  ['every event', {}, 8],
  ['seated concerts', { kind: 'concert', seated: true }, 4],
  ['comedy for 18 and over', { _id: 2, min_age: 18 }, 1],
  ['ID checks', { id_check: true }, 1],
  ['ID check at the Poetry Slam', { _id: 9, id_check: true }, 1],
  ['the Tango Evening', { _id: 7, dress_code: 'smart' }, 1]
]

for (const [what, filter, count] of expected) {
  const found = db.event_details.countDocuments(filter)
  if (found !== count) {
    throw new Error(`${what}: found ${found}, expected ${count}`)
  }
}
