-- Query 02: Identify events with the highest average rating, considering only those that have received at least 10 feedback submissions.

SELECT t.event_id,
       t.title,
       t.avg_rating,
       t.feedback_count
FROM (
    SELECT e.event_id,
           e.title,
           AVG(f.rating) AS avg_rating,
           COUNT(*) AS feedback_count
    FROM events e
    JOIN feedback f ON f.event_id = e.event_id
    GROUP BY e.event_id, e.title
    HAVING COUNT(*) >= 10
) AS t
WHERE t.avg_rating = (
    SELECT MAX(t2.avg_rating)
    FROM (
        SELECT AVG(f.rating) AS avg_rating
        FROM feedback f
        GROUP BY f.event_id
        HAVING COUNT(*) >= 10
    ) AS t2
);
