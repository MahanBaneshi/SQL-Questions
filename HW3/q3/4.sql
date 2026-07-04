SELECT 
    driver_id AS id,
    COUNT(*) AS driver_delivery_count
FROM deliveries
GROUP BY driver_id
HAVING driver_delivery_count > (
    SELECT AVG(user_delivery_count)
    FROM (
        SELECT COUNT(*) AS user_delivery_count
        FROM deliveries
        GROUP BY user_id
    ) t
);
