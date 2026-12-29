USE supply_chain;

SELECT shipping_mode,
       COUNT(*) AS items,
       ROUND(AVG(late_risk) * 100, 1) AS late_pct
FROM orders
WHERE delivery_status <> 'Shipping canceled'
GROUP BY shipping_mode
ORDER BY late_pct DESC;

SELECT delivery_status,
       ROUND(SUM(order_item_total)) AS revenue,
       ROUND(SUM(profit)) AS profit,
       ROUND(SUM(order_item_total) * 100 / SUM(SUM(order_item_total)) OVER (), 1) AS revenue_share
FROM orders
GROUP BY delivery_status
ORDER BY revenue DESC;
WITH monthly AS (
    SELECT DATE_FORMAT(order_date, '%Y-%m') AS month,
           ROUND(AVG(late_risk) * 100, 1) AS late_pct
    FROM orders
    WHERE delivery_status <> 'Shipping canceled'
    GROUP BY month
)
SELECT month, late_pct,
       ROUND(late_pct - LAG(late_pct) OVER (ORDER BY month), 1) AS change_from_last
FROM monthly
ORDER BY month;