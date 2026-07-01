SELECT 
    acc.ACCOUNT_NO,
    acc.BALANCE
FROM accounts acc
JOIN (
    SELECT ACCOUNT_NO, MAX(DATE) AS last_date
    FROM accounts
    GROUP BY ACCOUNT_NO
) AS `last one`
ON acc.ACCOUNT_NO = `last one`.ACCOUNT_NO
AND acc.DATE = `last one`.last_date
WHERE acc.BALANCE < -1000000000
ORDER BY acc.BALANCE ASC;
