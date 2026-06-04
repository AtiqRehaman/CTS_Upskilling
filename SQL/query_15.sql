-- Query 15: Identify overlapping sessions within the same event (i.e., session start and end times that conflict).

SELECT s1.event_id,
       s1.session_id AS session1_id,
       s1.title AS session1_title,
       s2.session_id AS session2_id,
       s2.title AS session2_title
FROM sessions s1
JOIN sessions s2
  ON s1.event_id = s2.event_id
 AND s1.session_id < s2.session_id
WHERE s1.start_time < s2.end_time
  AND s2.start_time < s1.end_time;
