SELECT 
    name,
    year_of_release,
    (global_sales * 1000000) AS global_sales_no_decimal
FROM games
WHERE global_sales > 20
ORDER BY year_of_release DESC, global_sales DESC
LIMIT 10;
