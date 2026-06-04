-- Query 17: Identify speakers who are handling more than one session across all events.

SELECT s.speaker_name,
       COUNT(*) AS session_count
FROM sessions s
GROUP BY s.speaker_name
HAVING COUNT(*) > 1;
