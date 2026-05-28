/*добавьте сюда запрос для решения задания 5*/
WITH menu_cte AS (
    -- Подзапрос 1. Извлекаем названия пицц и их цены из JSON-объекта
    SELECT 
        r.cafe_name,
        'Пицца' AS dish_type,
        pizza.key AS pizza_name,
        pizza.value::INT AS price
    FROM cafe.restaurants r,
    LATERAL jsonb_each_text(r.menu->'Пицца') AS pizza
    WHERE r.type = 'pizzeria' 
      AND r.menu IS NOT NULL 
      AND r.menu ? 'Пицца'
),
menu_with_rank AS (
    -- Подзапрос 2. Ранжируем пиццы внутри каждого заведения по убыванию цены
    SELECT 
        cafe_name,
        dish_type,
        pizza_name,
        price,
        ROW_NUMBER() OVER (
            PARTITION BY cafe_name 
            ORDER BY price DESC
        ) AS rank_num
    FROM menu_cte
)
-- Выбираем самые дорогие пиццы (ранг равен 1)
SELECT 
    cafe_name AS "Название заведения",
    dish_type AS "Тип блюда",
    pizza_name AS "Название пиццы",
    price AS "Цена"
FROM menu_with_rank
WHERE rank_num = 1
ORDER BY "Название заведения" ASC;
