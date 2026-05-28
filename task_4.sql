/*добавьте сюда запрос для решения задания 4*/
WITH pizza_counts AS (
    -- Подзапрос 1. Извлекаем объект внутри ключа 'Пицца' и считаем количество его элементов
    SELECT 
        cafe_name,
        jsonb_object_keys(menu->'Пицца') AS pizza_name
    FROM cafe.restaurants
    WHERE type = 'pizzeria' 
      AND menu IS NOT NULL 
      AND menu ? 'Пицца' -- Проверяем на наличие ключа в JSON
),
aggregated_counts AS (
    -- Подзапрос 2. Группируем и считаем общее количество пицц для каждого заведения
    SELECT 
        cafe_name AS "Название заведения",
        COUNT(pizza_name) AS "Количество пицц в меню"
    FROM pizza_counts
    GROUP BY cafe_name
),
ranked_pizzerias AS (
    -- Подзапрос 3. Ранжируем пиццерии, чтобы обработать возможные совпадения по максимуму
    SELECT 
        "Название заведения",
        "Количество пицц в меню",
        DENSE_RANK() OVER (ORDER BY "Количество пицц в меню" DESC) AS rnk
    FROM aggregated_counts
)
-- Выводим только абсолютных лидеров
SELECT 
    "Название заведения",
    "Количество пицц в меню"
FROM ranked_pizzerias
WHERE rnk = 1;
