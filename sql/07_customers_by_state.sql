-- В каких штатах больше всего уникальных покупателей с доставленными заказами?

SELECT
    c.customer_state,
    COUNT(DISTINCT c.customer_unique_id) AS customers_count
FROM customers c
JOIN orders o
    ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
GROUP BY c.customer_state
ORDER BY customers_count DESC;

/*
По количеству покупателей с доставленными заказами
лидирует штат SP - 39 156 покупателей.
Это примерно в 3,3 раза больше, чем в RJ - 11 917.
*/