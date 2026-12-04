-- Lesson 8.5, project step: how many people wait for each event,
-- every event listed. The planted bug used COUNT(*). It counted the
-- empty row that LEFT JOIN keeps for an event with nobody waiting.
-- Checked: the counts add up to the rows of waitlist_entries.
SELECT events.name AS event, COUNT(waitlist_entries.id) AS waiting
FROM events
LEFT JOIN waitlist_entries ON waitlist_entries.event_id = events.id
GROUP BY events.name
ORDER BY waiting DESC, event;
