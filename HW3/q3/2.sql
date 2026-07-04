SELECT 
    d.driver_id AS id,
    ROUND(AVG(r.rate),2) AS avg_rate
FROM deliveries d
JOIN rates r ON d.id = r.delivery_id
GROUP BY d.driver_id
ORDER BY avg_rate DESC, id ASC
LIMIT 10;