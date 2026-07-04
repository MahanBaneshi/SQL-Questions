SELECT airline_name, total_countries
FROM (
    SELECT 
        al.name AS airline_name,
        COUNT(DISTINCT ap.country) AS total_countries
    FROM Airline al
    JOIN Flight f ON al.airline_id = f.airline_id
    JOIN Airport ap ON f.source_id = ap.airport_id
    GROUP BY al.airline_id, al.name
) t
WHERE total_countries > 22
ORDER BY total_countries DESC, airline_name ASC;
