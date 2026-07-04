SELECT 
    driver_id AS id,
    COUNT(*) AS deliveries_in_busiest_day
FROM deliveries
WHERE DATE(requested_at) = (
    SELECT DATE(requested_at)
    FROM deliveries
    GROUP BY DATE(requested_at)
    ORDER BY COUNT(*) DESC
    LIMIT 1
)
GROUP BY driver_id
ORDER BY deliveries_in_busiest_day DESC
LIMIT 1;