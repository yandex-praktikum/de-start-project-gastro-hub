/*добавьте сюда запрос для решения задания 2*/
--Задание 2
--как изменяется средний чек для каждого заведения от года к году
DROP MATERIALIZED VIEW IF EXISTS cafe.v_avg_check_p;
CREATE MATERIALIZED VIEW cafe.v_avg_check_p
AS
	WITH avg AS (
		SELECT
			  EXTRACT(YEAR FROM s.date)  AS Y
			, r.name                     AS restaurant_name
			, r.restaurant_type
			, round(avg(s.avg_check), 2) AS avg_check
		FROM       cafe.sales       s
		INNER JOIN cafe.restaurants r ON s.restaurant_uuid = r.restaurant_uuid
		WHERE EXTRACT(YEAR FROM s.date) < 2023
		GROUP BY 
		      r.name
			, r.restaurant_type
			, EXTRACT(YEAR FROM s.date)
	)
	, prior_y AS (
		SELECT *, LAG(avg_check) OVER (PARTITION BY restaurant_name ORDER BY Y) AS prior_Y_avg_sum
		FROM avg
		ORDER BY restaurant_name, Y
	)
	SELECT *, abs(round(100 - avg_check/prior_Y_avg_sum*100, 2)) AS avg_change
	FROM prior_y;
