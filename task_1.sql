/*добавьте сюда запрос для решения задания 1*/
--Задание 1
--...у каких заведений самый высокий средний чек...
CREATE OR REPLACE VIEW cafe.v_max_avg_check_by_type
AS
	WITH avg AS (
		SELECT s.restaurant_uuid, round(avg(s.avg_check), -2) AS avg_check
		FROM cafe.sales s
		GROUP BY s.restaurant_uuid
	)
	, res AS (
		SELECT 
			  r.name AS restaurant_name
			, r.restaurant_type
			, avg.avg_check
			, row_number() OVER (PARTITION BY r.restaurant_type ORDER BY avg.avg_check DESC) AS rn
		FROM avg
		INNER JOIN cafe.restaurants r ON avg.restaurant_uuid = r.restaurant_uuid
	)
	SELECT
	      restaurant_name
		, restaurant_type
		, avg_check 
	FROM res
	WHERE rn<=3;
