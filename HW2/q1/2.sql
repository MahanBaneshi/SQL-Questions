SELECT 
    publisher,
    SUM(global_sales) AS total_global_sales
FROM games
GROUP BY publisher
ORDER BY total_global_sales DESC
LIMIT 1;
