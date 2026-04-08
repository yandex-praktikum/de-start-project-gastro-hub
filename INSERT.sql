/*Добавьте в этот файл запросы, которые наполняют данными таблицы в схеме cafe данными*/
INSERT INTO cafe.restaurants (restaurant_name, rest_type, menu)
SELECT m.cafe_name,
	s.type::cafe.restaurant_type,
	m.menu
FROM raw_data.menu AS m
LEFT JOIN raw_data.sales AS s ON m.cafe_name = s.cafe_name
GROUP BY m.cafe_name, s.TYPE, m.menu;

INSERT INTO cafe.managers (manager_name, manager_phone)
SELECT DISTINCT
	s.manager,
	s.manager_phone
FROM raw_data.sales AS s;

INSERT INTO cafe.restaurant_manager_work_dates (
	restaurant_uuid,
	manager_uuid,
	start_date,
	end_date
)
SELECT
	r.restaurant_uuid,
	m.manager_uuid,
	min(s.report_date),
	max(s.report_date)
FROM raw_data.sales AS s
LEFT JOIN cafe.restaurants AS r ON s.cafe_name = r.restaurant_name
LEFT JOIN cafe.managers m ON s.manager = m.manager_name
GROUP BY r.restaurant_uuid,
	m.manager_uuid;

INSERT INTO cafe.sales (
	date,
	restaurant_uuid,
	avg_check
)
SELECT 
	s.report_date,
	r.restaurant_uuid,
	s.avg_check
FROM raw_data.sales AS s
LEFT JOIN cafe.restaurants r ON s.cafe_name = r.restaurant_name;
