SELECT 
    name,
    year_of_release,
    other_sales,
    global_sales
FROM games
ORDER BY
    CASE WHEN year_of_release >= 2000 THEN 0 ELSE 1 END,
    CASE WHEN year_of_release >= 2000 THEN global_sales END DESC,
    CASE WHEN year_of_release < 2000 THEN other_sales END DESC,
    id ASC;
