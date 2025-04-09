/*Добавьте в этот файл запросы, которые наполняют данными таблицы в схеме cafe данными*/
INSERT INTO cafe.managers(name, phone)
SELECT DISTINCT manager, manager_phone 
FROM raw_data.sales;

INSERT INTO cafe.restaurants(name, restaurant_type, menu)
SELECT DISTINCT s.cafe_name name, s.TYPE::cafe.restaurant_type, m.menu
FROM raw_data.sales s
JOIN raw_data.menu  m ON s.cafe_name = m.cafe_name;

INSERT INTO cafe.restaurant_manager_work_dates(restaurant_uuid, manager_uuid, hired_from, hired_till)
SELECT r.restaurant_uuid, m.manager_uuid, min(s.report_date), max(s.report_date)
FROM       raw_data.sales   s
INNER JOIN cafe.restaurants r ON s.cafe_name = r.name
INNER JOIN cafe.managers    m ON m.name      = s.manager
GROUP BY r.restaurant_uuid, m.manager_uuid;

INSERT INTO cafe.sales(date, restaurant_uuid, avg_check)
SELECT s.report_date, r.restaurant_uuid, s.avg_check
FROM raw_data.sales s
INNER JOIN cafe.restaurants r ON s.cafe_name = r.name;
