SELECT 
    user_id AS id,
    COUNT(*) AS delivery_count
FROM deliveries
GROUP BY user_id
HAVING ABS(
    COUNT(*) - (
        SELECT AVG(user_delivery_count)
        FROM (
            SELECT COUNT(*) AS user_delivery_count
            FROM deliveries
            GROUP BY user_id
        ) t
    )
) <= 2;