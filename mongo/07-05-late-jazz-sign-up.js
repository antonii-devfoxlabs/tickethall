// Lesson 7.5, project step: the Late Jazz Session gets a sign-up list
// for its jam session, then the events with free sign-up slots are
// found by the fields inside sign_up.
db.event_details.updateOne(
  { _id: 8 },
  { $set: { sign_up: { opens: '23:00', slots: 4 } } }
)

db.event_details.find(
  { 'sign_up.slots': { $gt: 0 } },
  { name: 1, 'sign_up.opens': 1, _id: 0 }
).sort({ 'sign_up.opens': 1 })
