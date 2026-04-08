/*добавьте сюда запрос для решения задания 5*/
WITH pizza_menu_item AS (
	-- Шаг 1. Вынимаем название "Пицца", названия пицц и цены из jsonb
	SELECT 
		r.restaurant_name,
		'Пицца' AS dish_type,
		j.key AS pizza_name,
		cast(j.value AS integer) AS price 
	FROM cafe.restaurants r,
		jsonb_each_text(r.menu -> 'Пицца') AS j
	WHERE r.rest_type = 'pizzeria'
),
ranked_pizzas AS (
	-- Шаг 2. Присваиваем ранги по цене (по убыванию)
	SELECT 
		pmi.restaurant_name,
		pmi.dish_type,
		pmi.pizza_name,
		pmi.price, 
		ROW_NUMBER() OVER (PARTITION BY pmi.restaurant_name ORDER BY pmi.price desc) AS price_rank
	FROM pizza_menu_item pmi 
)
-- Шаг 3. Выбираем самую дорогую пиццу ( с рангом 1).
SELECT 
	rp.restaurant_name,
	rp.dish_type,
	rp.pizza_name,
	rp.price
FROM ranked_pizzas AS rp
WHERE rp.price_rank = 1;
