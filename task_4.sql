/*добавьте сюда запрос для решения задания 4*/
WITH pizza_menu_item AS (
	-- Шаг 1: извлекаем названия пиццерий и меню пицц в виде JSON‑объекта
	SELECT r.restaurant_name,
		(r.menu -> 'Пицца') AS pizza_menu
	FROM cafe.restaurants r 
	WHERE rest_type = 'pizzeria'
),
pizza_dishes AS (
	-- Шаг 2: преобразуем JSON‑объект в строки с названиями блюд
	SELECT
		pmi.restaurant_name,
		jsonb_each(pmi.pizza_menu) AS dish_name
	FROM pizza_menu_item pmi 
),
restaurant_counts AS (
	-- Шаг 3: группируем по названию пиццерии и считаем количество блюд
	SELECT 
		pd.restaurant_name,
		count(pd.dish_name) AS dish_count
	FROM pizza_dishes AS pd 
	GROUP BY pd.restaurant_name 
),
ranked_restaurants AS (
	-- Шаг 4: ранжируем пиццерии по количеству блюд (по убыванию)
	SELECT 
		rc.restaurant_name,
		rc.dish_count,
		DENSE_RANK() OVER (ORDER BY rc.dish_count DESC) AS rank_by_dishes
	FROM restaurant_counts rc 
);
-- Шаг 5: выбираем только пиццерии на первом месте по количеству блюд
SELECT 
	rr.restaurant_name,
	rr.dish_count
FROM ranked_restaurants rr
WHERE rr.rank_by_dishes = 1
ORDER BY rr.restaurant_name;
