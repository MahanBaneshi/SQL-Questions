WITH departures AS (
    SELECT source_id AS airport_id, COUNT(*) AS total_departures
    FROM Flight
    GROUP BY source_id
),
arrivals AS (
    SELECT dest_id AS airport_id, COUNT(*) AS total_arrivals
    FROM Flight
    GROUP BY dest_id
)
SELECT
    a.airport_id,
    a.name AS airport_name,
    d.total_departures,
    r.total_arrivals
FROM Airport a
JOIN departures d ON a.airport_id = d.airport_id
JOIN arrivals r ON a.airport_id = r.airport_id
ORDER BY (d.total_departures + r.total_arrivals) DESC, airport_name ASC;