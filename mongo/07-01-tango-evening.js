// Lesson 7.1, Your turn: the Tango Evening's details, then an ID
// check at the door of every event for 16 and over.
db.event_details.insertOne({
  _id: 7,
  name: 'Tango Evening',
  kind: 'dance',
  dress_code: 'smart'
})

db.event_details.updateMany({ min_age: 16 }, { $set: { id_check: true } })
