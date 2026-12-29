SELECT
    c.name AS country,
    ROUND(AVG(a.velocity)::numeric, 1) AS avg_speed,
    COUNT(*) AS planes_count
FROM countries c
JOIN aeroplanes a ON c.id = a.country_id
WHERE a.velocity IS NOT NULL
GROUP BY c.name
HAVING COUNT(*) >= 5
ORDER BY avg_speed DESC;