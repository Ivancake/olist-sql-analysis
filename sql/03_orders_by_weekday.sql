-- сколько в среднем доставленных заказов оформлялось за один календарный день каждого дня недели?
WITH DATES AS (
	SELECT
		GENERATE_SERIES(
			MIN(ORDER_PURCHASE_TIMESTAMP)::DATE,
			MAX(ORDER_PURCHASE_TIMESTAMP)::DATE,
			INTERVAL '1 day'
		)::DATE AS DATE
	FROM
		ORDERS
),
WEEKDAY_COUNTS AS (
	SELECT
		EXTRACT(
			ISODOW
			FROM
				DATE
		) AS DAY_OF_WEEK,
		COUNT(*) AS COUNT_DATES
	FROM
		DATES
	GROUP BY
		EXTRACT(
			ISODOW
			FROM
				DATE
		)
),
ORDER_COUNTS AS (
	SELECT
		W.DAY_OF_WEEK AS DAY_OF_WEEK,
		COUNT(O.ORDER_ID) AS ORDERS_COUNT
	FROM
		WEEKDAY_COUNTS W
		LEFT JOIN ORDERS O ON W.DAY_OF_WEEK = EXTRACT(
			ISODOW
			FROM
				O.ORDER_PURCHASE_TIMESTAMP
		)
		AND O.ORDER_STATUS = 'delivered'
	GROUP BY
		W.DAY_OF_WEEK
)

SELECT
    W.DAY_OF_WEEK,
    ROUND(O.ORDERS_COUNT::NUMERIC / W.COUNT_DATES, 2) AS AVG_ORDERS_PER_DAY
FROM WEEKDAY_COUNTS W
JOIN ORDER_COUNTS O ON W.DAY_OF_WEEK = O.DAY_OF_WEEK
ORDER BY W.DAY_OF_WEEK;
/*Среднее количество оформлений заказов, которые впоследствии были доставлены, выше в будни,
чем в выходные. Максимум приходится на понедельник — 141,45 заказа за день,
минимум на субботу — 95,95. При расчёте учтено количество календарных дней каждого типа в периоде.*/