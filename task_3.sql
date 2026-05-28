/*добавьте сюда запрос для решения задания 3*/
SELECT 
    r.cafe_name AS "Название заведения",
    -- Считаем количество записей о работе менеджеров
    COUNT(w.manager_uuid) - 1 AS "Сколько раз менялся менеджер"
FROM cafe.restaurants r
JOIN cafe.restaurant_manager_work_dates w ON r.restaurant_uuid = w.restaurant_uuid
GROUP BY r.restaurant_uuid, r.cafe_name
-- Отсекаем заведения, где не сменялся менеджер (был всего 1 менеджер)
HAVING COUNT(w.manager_uuid) - 1 > 0
-- Сортируем от самых частых смен к редким
ORDER BY "Сколько раз менялся менеджер" DESC, r.cafe_name ASC
-- Ограничиваем вывод топ-3 заведениями
LIMIT 3;
