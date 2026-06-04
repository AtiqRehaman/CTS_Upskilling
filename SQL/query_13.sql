-- Query 13: Calculate the average feedback rating of events conducted in each city.

SELECT e.city,
       AVG(f.rating) AS avg_feedback_rating
FROM events e
JOIN feedback f ON f.event_id = e.event_id
GROUP BY e.city;
