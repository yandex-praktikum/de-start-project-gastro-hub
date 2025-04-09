/*добавьте сюда запрос для решения задания 5*/
--Задание 5
--Найдите самую дорогую пиццу для каждой пиццерии
WITH menu_cte AS (
	SELECT r.name, 'Пицца' AS dish_type, jsonb_each(menu -> 'Пицца') AS pizza
	FROM  cafe.restaurants r
	WHERE r.restaurant_type = 'pizzeria'
)
, menu_with_rank AS (
	SELECT name, dish_type, (pizza).key AS dish, (pizza).value AS price, row_number() OVER (PARTITION BY name ORDER BY (pizza).value DESC) AS rn
	FROM menu_cte p
)
SELECT name, dish_type, dish, price
FROM menu_with_rank
WHERE rn = 1
ORDER BY name;
