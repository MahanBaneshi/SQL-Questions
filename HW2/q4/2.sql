SELECT 
    t.first_name,
    t.last_name,
    COUNT(tr.taker_order) AS num_takes
FROM Trader t
JOIN `Order` ordr
    ON t.ID = ordr.trader
LEFT JOIN Trade tr
    ON ordr.order_id = tr.taker_order
GROUP BY 
    t.first_name,
    t.last_name
ORDER BY 
    num_takes DESC
LIMIT 10;
