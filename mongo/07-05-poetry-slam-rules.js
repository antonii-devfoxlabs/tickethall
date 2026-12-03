// Lesson 7.5, Your turn: the Poetry Slam's rules, kept with its other
// details.
db.event_details.updateOne(
  { _id: 9 },
  { $set: { rules: { minutes: 3, props: false } } }
)

db.event_details.findOne({ _id: 9 }, { rules: 1, _id: 0 })
