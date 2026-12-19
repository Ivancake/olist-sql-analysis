-- Какая доля покупателей совершила больше одной покупки?

WITH customer_order_counts AS (
    SELECT
        c.customer_unique_id,
        COUNT(o.order_id) AS orders_count
    FROM orders o
    JOIN customers c
        ON c.customer_id = o.customer_id
    WHERE o.order_status = 'delivered'
    GROUP BY c.customer_unique_id
)
SELECT
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (
        WHERE orders_count > 1
    ) AS repeat_customers,
    ROUND(
        COUNT(*) FILTER (
            WHERE orders_count > 1
        ) * 100.0 / COUNT(*),
        2
    ) AS repeat_customers_percent
FROM customer_order_counts;

/*
За весь период представленных данных 3,00% покупателей
с доставленными заказами совершили две и более покупки
с таким статусом - 2 801 из 93 358 покупателей.
*/