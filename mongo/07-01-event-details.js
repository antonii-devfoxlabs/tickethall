// Lesson 7.1: the details of Tickethall's events, one document per
// event, in the collection event_details. Each _id is the event's id
// in PostgreSQL's events table; the name is copied from there, so a
// document reads on its own. Every line-up and rule is invented.
db.event_details.insertOne({
  _id: 1,
  name: 'Lumen Quartet',
  kind: 'concert',
  lineup: ['violin', 'violin', 'viola', 'cello']
})

db.event_details.insertMany([
  { _id: 2, name: 'Night of Comedy', kind: 'comedy', min_age: 16 },
  {
    _id: 3,
    name: 'Harbour Jazz Trio',
    kind: 'concert',
    lineup: ['piano', 'double bass', 'drums']
  },
  {
    _id: 4,
    name: 'Fado Night',
    kind: 'concert',
    lineup: ['voice', 'Portuguese guitar', 'classical guitar']
  },
  {
    _id: 5,
    name: 'Open Mic Night',
    kind: 'open mic',
    sign_up: { opens: '19:30', slots: 12 }
  },
  {
    _id: 8,
    name: 'Late Jazz Session',
    kind: 'concert',
    lineup: ['saxophone', 'piano', 'drums']
  },
  {
    _id: 9,
    name: 'Poetry Slam',
    kind: 'spoken word',
    min_age: 16,
    judges: 5
  }
])

// The comedian asked for an older audience.
db.event_details.updateOne({ _id: 2 }, { $set: { min_age: 18 } })

// Every concert is seated.
db.event_details.updateMany(
  { kind: 'concert' },
  { $set: { seated: true } }
)
