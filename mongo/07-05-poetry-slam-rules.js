// Lesson 7.5, Your turn: the Poetry Slam's rules, kept with its other
// details, then found by a field inside them.
db.event_details.updateOne(
  { _id: 9 },
  { $set: { rules: { minutes: 3, props: false } } }
)

db.event_details.find({ 'rules.minutes': 3 }, { name: 1, _id: 0 })
