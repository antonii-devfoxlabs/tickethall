// Lesson 7.2, Your turn: the newsletter's events (drums in the line-up,
// or a sign-up list), then three more sign-ups at the open mic and an
// age limit of 18 for the Tango Evening.
db.event_details.find(
  { $or: [ { lineup: 'drums' }, { sign_up: { $exists: true } } ] },
  { name: 1, _id: 0 }
).sort({ name: 1 })

db.event_details.updateOne({ _id: 5 }, { $inc: { 'sign_up.slots': -3 } })
db.event_details.updateOne({ _id: 7 }, { $set: { min_age: 18 } })
