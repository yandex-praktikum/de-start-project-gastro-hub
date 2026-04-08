/*добавьте сюда запрос для решения задания 2*/
CREATE MATERIALIZED VIEW cafe.mv_year_over_year_restaurant_growth as
WITH yearly_avg AS (
	SELECT
		EXTRACT(YEAR FROM s.date) AS one_year,
    	s.restaurant_uuid,
    	ROUND(AVG(s.avg_check), 2) AS avg_check_current_year
  	FROM cafe.sales AS s
  	WHERE EXTRACT(YEAR FROM s.date) != 2023  
  	GROUP BY one_year, s.restaurant_uuid
),
year_with_lag AS (
  	SELECT
    	ya.one_year,
    	r.restaurant_name,
    	r.rest_type,
    	ya.avg_check_current_year,
    	LAG(ya.avg_check_current_year) OVER (
      	PARTITION BY r.restaurant_name
      	ORDER BY ya.one_year
    	) AS prev_year_avg_check
  	FROM yearly_avg ya
  	LEFT JOIN cafe.restaurants AS r ON ya.restaurant_uuid = r.restaurant_uuid
)
SELECT
  	wl.one_year,
  	wl.restaurant_name,
  	wl.rest_type,
  	wl.avg_check_current_year,
  	wl.prev_year_avg_check,
  	ROUND(
    	(wl.avg_check_current_year - wl.prev_year_avg_check)
    	* 100.0 / wl.prev_year_avg_check,
    	2
  	) AS year_over_year_change_pct
FROM year_with_lag wl
ORDER BY wl.restaurant_name, wl.one_year ASC;
