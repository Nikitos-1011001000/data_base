SELECT
    on_ground,
    COUNT(*) AS planes_count,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 1) AS share_percent
FROM aeroplanes
GROUP BY on_ground;