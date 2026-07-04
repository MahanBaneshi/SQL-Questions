SELECT airline_id, airline_name, avg_delay_minutes
FROM (
    SELECT
        al.airline_id,
        al.name AS airline_name,
        ROUND(AVG(TIMESTAMPDIFF(MINUTE, f.scheduled_arrival, f.actual_arrival)), 2) AS avg_delay_minutes
    FROM Airline al
    INNER JOIN Flight f ON f.airline_id = al.airline_id
    AND f.actual_arrival > f.scheduled_arrival
    GROUP BY al.airline_id, al.name
) t
ORDER BY avg_delay_minutes ASC
LIMIT 3;
