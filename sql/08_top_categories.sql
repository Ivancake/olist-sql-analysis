-- Какие категории товаров лидируют по количеству проданных единиц?
-- Учитываем только доставленные заказы.

SELECT
    COALESCE(
        ct.product_category_name_english,
        p.product_category_name,
        'unknown'
    ) AS name_category,
    COUNT(*) AS items_count
FROM order_items oi
JOIN orders o
    ON o.order_id = oi.order_id
JOIN products p
    ON p.product_id = oi.product_id
LEFT JOIN category_translation ct
    ON ct.product_category_name = p.product_category_name
WHERE o.order_status = 'delivered'
GROUP BY
    COALESCE(
        ct.product_category_name_english,
        p.product_category_name,
        'unknown'
    )
ORDER BY items_count DESC;

/*
По количеству проданных единиц товаров в доставленных заказах
лидируют категории:
- товары для спальни, ванной и стола - 10 953 единицы;
- здоровье и красота - 9 465;
- спорт и отдых - 8 431.
*/