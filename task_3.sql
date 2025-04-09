/*добавьте сюда запрос для решения задания 3*/
--Задание 3
--Найдите топ-3 заведения, где чаще всего менялся менеджер за весь период
SELECT r.name, count(rmwd.manager_uuid) AS manager_changes
FROM       cafe.restaurant_manager_work_dates rmwd
INNER JOIN cafe.restaurants                   r    ON r.restaurant_uuid = rmwd.restaurant_uuid
GROUP BY r.name
ORDER BY count(rmwd.manager_uuid) DESC
LIMIT 3;
