/*добавьте сюда запрос для решения задания 4*/
--Задание 4
--...пиццерию с самым большим количеством пицц в меню.
WITH pizzeria AS (
	SELECT r.name, (jsonb_each(menu -> 'Пицца')).key AS pizza_name
	FROM  cafe.restaurants r
	WHERE r.restaurant_type = 'pizzeria'
)
, gr AS (
	SELECT name, count(*) AS pizza_amount
	FROM       pizzeria p
	GROUP BY name
	ORDER BY pizza_amount DESC
)
, rnk AS (
	SELECT *, DENSE_RANK() OVER (ORDER BY pizza_amount DESC) AS rn
	FROM gr
)
SELECT name, pizza_amount
FROM rnk
WHERE rn = 1;
