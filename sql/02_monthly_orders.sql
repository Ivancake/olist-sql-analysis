-- Сколько заказов покупатели оформляли каждый месяц?

WITH calendar_month AS (
    SELECT
        GENERATE_SERIES(
            DATE_TRUNC('month', MIN(order_purchase_timestamp))::date,
            DATE_TRUNC('month', MAX(order_purchase_timestamp))::date,
            INTERVAL '1 month'
        )::date AS month
    FROM orders
)
SELECT
    c.month,
    COUNT(o.order_id) AS orders_count
FROM calendar_month c
LEFT JOIN orders o
    ON c.month = DATE_TRUNC('month', o.order_purchase_timestamp)::date
GROUP BY c.month
ORDER BY c.month;

/*
Вывод:
В первые и последние месяцы представленного периода заказов
значительно меньше, чем в остальные месяцы. Это может быть
связано с неполнотой данных и требует дополнительной проверки.
Максимальное количество заказов зафиксировано в ноябре
2017 года — 7 544.
*/