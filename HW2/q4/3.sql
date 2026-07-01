SELECT 
    t.first_name,
    t.last_name
FROM Trader t
JOIN `Order` ord
    ON t.ID = ord.trader
LEFT JOIN Trade tr_maker
    ON ord.order_id = tr_maker.maker_order
LEFT JOIN Trade tr_taker
    ON ord.order_id = tr_taker.taker_order
WHERE 
    tr_maker.maker_order IS NOT NULL
    AND tr_taker.taker_order IS NULL
GROUP BY 
    t.first_name,
    t.last_name
ORDER BY 
    t.last_name DESC,
    t.first_name DESC;
