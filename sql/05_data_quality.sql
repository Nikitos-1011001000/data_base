SELECT
    COUNT(*) AS total_rows,
    COUNT(*) FILTER (WHERE icao24 IS NULL) AS null_icao,
    COUNT(*) FILTER (WHERE latitude NOT BETWEEN -90 AND 90) AS bad_latitude,
    COUNT(*) FILTER (WHERE longitude NOT BETWEEN -180 AND 180) AS bad_longitude,
    COUNT(*) FILTER (WHERE velocity < 0) AS negative_speed,
    COUNT(DISTINCT icao24) AS unique_planes
FROM aeroplanes;