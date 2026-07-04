SELECT 
    a.airport_id,
    a.name AS airport_name,
    a.country,
    COUNT(*) AS international_connections
FROM Flight flight
JOIN Airport a ON flight.source_id = a.airport_id
JOIN Airport d ON flight.dest_id = d.airport_id
WHERE a.country <> d.country
GROUP BY a.airport_id, a.name, a.country
ORDER BY international_connections DESC
LIMIT 1;