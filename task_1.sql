/*добавьте сюда запрос для решения задания 1*/
CREATE OR REPLACE VIEW cafe.v_top_restaurants_by_type AS
WITH restaurant_avg_check AS (
    -- Подзапрос 1. Считаем средний чек для каждого ресторана за все даты
    SELECT 
        restaurant_uuid,
        ROUND(AVG(avg_check), 2) AS global_avg_check
    FROM cafe.sales
    GROUP BY restaurant_uuid
),
ranked_restaurants AS (
    -- Подзапрос 2. Присоединяем информацию о ресторанах и ранжируем их внутри каждого типа
    SELECT 
        r.cafe_name AS "Название заведения",
        r.type AS "Тип заведения",
        rac.global_avg_check AS "Средний чек",
        ROW_NUMBER() OVER (
            PARTITION BY r.type 
            ORDER BY rac.global_avg_check DESC
        ) AS rank_num
    FROM restaurant_avg_check rac
    JOIN cafe.restaurants r ON rac.restaurant_uuid = r.restaurant_uuid
)
-- Фильтруем топ-3 заведения для каждого типа
SELECT 
    "Название заведения",
    "Тип заведения",
    "Средний чек"
FROM ranked_restaurants
WHERE rank_num <= 3;
