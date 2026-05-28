-- 1. Наполнение таблицы ресторанов
INSERT INTO cafe.restaurants (cafe_name, type, menu)
SELECT DISTINCT ON (s.cafe_name)
    s.cafe_name,
    s.type::cafe.restaurant_type,
    m.menu
FROM raw_data.sales s
LEFT JOIN raw_data.menu m ON s.cafe_name = m.cafe_name;

-- 2. Наполнение таблицы менеджеров
INSERT INTO cafe.managers (manager, manager_phone)
SELECT DISTINCT 
    manager, 
    manager_phone
FROM raw_data.sales;

-- 3. Наполнение таблицы периодов работы менеджеров
INSERT INTO cafe.restaurant_manager_work_dates (restaurant_uuid, manager_uuid, start_date, end_date)
SELECT 
    r.restaurant_uuid,
    m.manager_uuid,
    MIN(s.report_date) AS start_date,
    MAX(s.report_date) AS end_date
FROM raw_data.sales s
JOIN cafe.restaurants r ON s.cafe_name = r.cafe_name
JOIN cafe.managers m ON s.manager = m.manager AND s.manager_phone = m.manager_phone
GROUP BY r.restaurant_uuid, m.manager_uuid;

-- 4. Наполнение таблицы ежедневных продаж
INSERT INTO cafe.sales (date, restaurant_uuid, avg_check)
SELECT 
    s.report_date,
    r.restaurant_uuid,
    s.avg_check
FROM raw_data.sales s
JOIN cafe.restaurants r ON s.cafe_name = r.cafe_name;
