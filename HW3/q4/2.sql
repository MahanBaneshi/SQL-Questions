SELECT 
    p.id,
    p.name,
    c.team AS coach_team,
    pl.team AS player_team
FROM Coach c
JOIN Player pl ON c.id = pl.id
JOIN Person p ON p.id = c.id
WHERE c.team <> pl.team;