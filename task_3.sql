/*добавьте сюда запрос для решения задания 3*/
SELECT r.restaurant_name,
	count(rmwd.manager_uuid) AS total_manager
FROM cafe.restaurant_manager_work_dates rmwd
LEFT JOIN cafe.restaurants r ON rmwd.restaurant_uuid = r.restaurant_uuid 
GROUP BY r.restaurant_name
ORDER BY total_manager DESC
LIMIT 3;
