-- Какой был средний чек доставленного заказа в каждом месяце?
-- Учитываем только стоимость товаров без доставки.

WITH order_totals AS (
    SELECT
        o.order_id,
        DATE_TRUNC('month', o.order_purchase_timestamp)::date AS month,
        SUM(oi.price) AS sum_price
    FROM orders o
    JOIN order_items oi
        ON o.order_id = oi.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY o.order_id
)
SELECT
    month,
    ROUND(AVG(sum_price), 2) AS avg_order_value
FROM order_totals
GROUP BY month
ORDER BY month;

/*
В январе 2017 - августе 2018 года средний чек доставленного
заказа без учёта стоимости доставки колебался от 124,38 до 149,06.
Минимум за этот период наблюдался в июле 2017 года,
максимум - в январе 2017 года.
Устойчивого роста или снижения среднего чека не наблюдалось.
*/