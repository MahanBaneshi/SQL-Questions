SELECT 
    YEAR(t.DATE) AS YEAR_DATE,
    t.DATE,
    t.transaction_count
FROM (
    SELECT 
        DATE,
        COUNT(*) AS transaction_count
    FROM accounts
    GROUP BY DATE
) AS t
WHERE t.transaction_count > 10
ORDER BY t.transaction_count DESC;

