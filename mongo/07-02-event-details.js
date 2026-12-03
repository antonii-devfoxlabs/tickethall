// Lesson 7.2: questions about the event details, asked with operators
// (comparison, $in, $exists, $or, $and), dot notation and lists, a
// projection, sort and limit; then three changes: $set with dot
// notation, $inc and $unset. The queries change nothing; they are kept
// here in the lesson's order to run with load().
db.event_details.find({ min_age: { $gt: 16 } })
db.event_details.find({ min_age: { $gte: 16 } })
db.event_details.find({ min_age: { $lt: 18 } })

db.event_details.find({ min_age: { $gte: 16 } }, { name: 1, min_age: 1 })
db.event_details.find(
  { min_age: { $gte: 16 } },
  { name: 1, min_age: 1, _id: 0 }
)

db.event_details.find({ min_age: { $exists: false } }, { name: 1, _id: 0 })
db.event_details.find(
  {
    $or: [
      { min_age: { $lt: 18 } },
      { min_age: { $exists: false } }
    ]
  },
  { name: 1, _id: 0 }
)

db.event_details.find({ min_age: { $ne: 18 } }, { name: 1, _id: 0 })
db.event_details.find({ kind: { $eq: 'comedy' } }, { name: 1, _id: 0 })
db.event_details.find(
  { kind: { $in: ['comedy', 'spoken word'] } },
  { name: 1, kind: 1, _id: 0 }
)

db.event_details.find(
  { 'sign_up.slots': { $gt: 10 } },
  { name: 1, sign_up: 1, _id: 0 }
)
db.event_details.find({ lineup: 'piano' }, { name: 1, lineup: 1, _id: 0 })

db.event_details.find(
  { kind: 'concert', lineup: 'drums' },
  { name: 1, _id: 0 }
)
db.event_details.find(
  {
    $and: [
      { kind: { $ne: 'concert' } },
      { kind: { $ne: 'comedy' } }
    ]
  },
  { name: 1, kind: 1, _id: 0 }
)

db.event_details.find(
  { kind: 'concert' },
  { name: 1, _id: 0 }
).sort({ name: 1 }).limit(2)
db.event_details.find(
  {},
  { name: 1, min_age: 1, _id: 0 }
).sort({ min_age: -1, name: 1 }).limit(3)

db.event_details.updateOne(
  { _id: 5 },
  { $set: { 'sign_up.opens': '19:00' } }
)
db.event_details.updateOne({ _id: 5 }, { $inc: { 'sign_up.slots': -1 } })
db.event_details.updateOne({ _id: 9 }, { $unset: { judges: '' } })
