SELECT 
    user_id AS id,
    COUNT(DISTINCT ST_AsText(dest)) AS unique_destinations
FROM deliveries
GROUP BY user_id
ORDER BY unique_destinations DESC
LIMIT 3;
