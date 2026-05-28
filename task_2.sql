/*добавьте сюда запрос для решения задания 2*/
CREATE MATERIALIZED VIEW cafe.mv_restaurant_yearly_avg_check AS
WITH yearly_avg AS (
    -- Подзапрос 1. Считаем средний чек по годам для каждого ресторана, исключая 2023 год
    SELECT 
        EXTRACT(YEAR FROM date)::INT AS report_year,
        restaurant_uuid,
        ROUND(AVG(avg_check), 2) AS current_year_avg
    FROM cafe.sales
    WHERE EXTRACT(YEAR FROM date) != 2023
    GROUP BY EXTRACT(YEAR FROM date), restaurant_uuid
),
lagged_data AS (
    -- Подзапрос 2. Присоединяем информацию о ресторанах и чек за прошлый год через LAG
    SELECT 
        y.report_year AS "Год",
        r.cafe_name AS "Название заведения",
        r.type AS "Тип заведения",
        y.current_year_avg AS "Средний чек в текущем году",
        LAG(y.current_year_avg) OVER (
            PARTITION BY r.restaurant_uuid 
            ORDER BY y.report_year
        ) AS "Средний чек в предыдущем году"
    FROM yearly_avg y
    JOIN cafe.restaurants r ON y.restaurant_uuid = r.restaurant_uuid
)
-- Считаем процентное изменение и формируем итоговую таблицу
SELECT 
    "Год",
    "Название заведения",
    "Тип заведения",
    "Средний чек в текущем году",
    "Средний чек в предыдущем году",
    ROUND(
        (("Средний чек в текущем году" - "Средний чек в предыдущем году") / "Средний чек в предыдущем году") * 100, 
        2
    ) AS "Изменение среднего чека в %"
FROM lagged_data
ORDER BY "Название заведения", "Год";
