-- Query 06: Generate a report showing the number of resources (PDFs, images, links) uploaded for each event.

SELECT e.event_id,
       e.title,
       SUM(CASE WHEN r.resource_type = 'pdf' THEN 1 ELSE 0 END) AS pdf_count,
       SUM(CASE WHEN r.resource_type = 'image' THEN 1 ELSE 0 END) AS image_count,
       SUM(CASE WHEN r.resource_type = 'link' THEN 1 ELSE 0 END) AS link_count,
       COUNT(r.resource_id) AS total_resources
FROM events e
LEFT JOIN resources r ON r.event_id = e.event_id
GROUP BY e.event_id, e.title;
