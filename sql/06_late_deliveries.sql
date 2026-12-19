-- какая доля доставленных заказов прибыла позже обещанного срока?
WITH
	TOTAL_ORDER AS (
		SELECT
			COUNT(ORDER_ID) AS TOTAL_ORDERS
		FROM
			ORDERS
		WHERE
			ORDER_DELIVERED_CUSTOMER_DATE IS NOT NULL
			AND ORDER_ESTIMATED_DELIVERY_DATE IS NOT NULL
			AND ORDER_STATUS = 'delivered'
	),
	LATE_ORDER AS (
		SELECT
			COUNT(ORDER_ID) FILTER (
				WHERE
					ORDER_DELIVERED_CUSTOMER_DATE::DATE > ORDER_ESTIMATED_DELIVERY_DATE::DATE
			) AS LATE_ORDERS
		FROM
			ORDERS
		WHERE
			ORDER_DELIVERED_CUSTOMER_DATE IS NOT NULL
			AND ORDER_ESTIMATED_DELIVERY_DATE IS NOT NULL
			AND ORDER_STATUS = 'delivered'
	)
SELECT
	(
		SELECT
			TOTAL_ORDERS
		FROM
			TOTAL_ORDER
	),
	(
		SELECT
			LATE_ORDERS
		FROM
			LATE_ORDER
	),
	ROUND(
		(
			(
				SELECT
					LATE_ORDERS
				FROM
					LATE_ORDER
			) * 100. / (
				SELECT
					TOTAL_ORDERS
				FROM
					TOTAL_ORDER
			)
		),
		2
	) AS LATE_PERCENT;
/*Из 96 470 доставленных заказов с обеими датами опоздали 6 534 - 6,77%.
Остальные 93,23% доставлены в обещанный день или раньше.*/