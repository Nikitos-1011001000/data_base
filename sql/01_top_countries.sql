SELECT
    c.name AS country,
    COUNT(*) AS planes_count
FROM countries c
JOIN aeroplanes a ON c.id = a.country_id
GROUP BY c.name
ORDER BY planes_count DESC
LIMIT 10;