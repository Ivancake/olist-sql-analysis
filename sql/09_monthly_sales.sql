-- Как менялась общая стоимость проданных товаров по месяцам?
-- Стоимость доставки не включаем.

SELECT
    DATE_TRUNC('month', o.order_purchase_timestamp)::date AS month,
    SUM(oi.price) AS sum_price
FROM orders o
JOIN order_items oi
    ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY DATE_TRUNC('month', o.order_purchase_timestamp)::date
ORDER BY month;

/*
Общая стоимость товаров в доставленных заказах без учёта
стоимости доставки в течение 2017 года в целом росла,
хотя были месяцы со снижением.
Максимум зафиксирован в ноябре 2017 года - 987 765,37.
В январе - августе 2018 года показатель колебался
примерно от 826 до 978 тысяч.
*/