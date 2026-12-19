-- сколько в среднем дней проходило от оформления заказа до доставки в каждом месяце?
SELECT
	DATE_TRUNC('month', ORDER_PURCHASE_TIMESTAMP) AS DATE,
	ROUND(
		AVG(
			EXTRACT(
				EPOCH
				FROM
					(
						ORDER_DELIVERED_CUSTOMER_DATE - ORDER_PURCHASE_TIMESTAMP
					)
			) / 86400.0
		),
		2
	) AS AVG_DAYS
FROM
	ORDERS
WHERE
	ORDER_STATUS = 'delivered'
GROUP BY
	DATE_TRUNC('month', ORDER_PURCHASE_TIMESTAMP)
ORDER BY
	DATE;
/*Наибольшее среднее время доставки наблюдалось у заказов, оформленных в сентябре 2016 года - 54,81 дня.
Однако в этом месяце было мало заказов, поэтому результат требует осторожной интерпретации.
С марта по август 2018 года среднее время доставки последовательно сократилось с 16,30 до 7,73 дня.
Это может указывать на улучшение логистики, но для проверки причины нужен дополнительный анализ.*/