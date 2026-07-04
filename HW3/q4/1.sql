INSERT INTO Player (id, team, age)
SELECT p.id, 'Chelsea', 24
FROM Person p
LEFT JOIN Player pl ON p.id = pl.id
LEFT JOIN Coach c ON p.id = c.id
LEFT JOIN Refree r ON p.id = r.id
WHERE pl.id IS NULL 
  AND c.id IS NULL 
  AND r.id IS NULL;