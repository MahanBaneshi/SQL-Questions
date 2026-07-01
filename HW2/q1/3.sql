SELECT 
    COALESCE(genre, 'OTHER') AS genre_name,
    SUM(other_sales) AS total_other_sales
FROM games
GROUP BY COALESCE(genre, 'OTHER')
ORDER BY total_other_sales DESC
LIMIT 1;
