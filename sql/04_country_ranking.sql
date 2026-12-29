WITH country_stats AS (
    SELECT
        c.name AS country,
        COUNT(*) AS planes_count,
        ROUND(AVG(a.velocity)::numeric, 1) AS avg_speed
    FROM countries c
    JOIN aeroplanes a ON c.id = a.country_id
    GROUP BY c.name
)
SELECT
    country,
    planes_count,
    avg_speed,
    ROUND(100.0 * planes_count / SUM(planes_count) OVER (), 1) AS share_percent,
    RANK() OVER (ORDER BY planes_count DESC) AS country_rank
FROM country_stats
ORDER BY country_rank;