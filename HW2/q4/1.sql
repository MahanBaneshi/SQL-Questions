SELECT 
    t.first_name,
    t.last_name,
    AVG(o.price) AS avg_order_price
FROM Trader t
JOIN `Order` o
    ON t.ID = o.trader
GROUP BY 
    t.first_name,
    t.last_name
ORDER BY 
    t.first_name DESC,
    t.last_name DESC;
