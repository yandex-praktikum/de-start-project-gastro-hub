/*добавьте сюда запрос для решения задания 1*/
CREATE VIEW cafe.top_restaurants_by_type AS
WITH restaurant_avg AS (
	SELECT s.restaurant_uuid,
		round(avg(s.avg_check), 2) AS rest_avg
	FROM cafe.sales s
	GROUP BY s.restaurant_uuid
),
ranked_restaurants AS (
	SELECT
		r.restaurant_name,
		r.rest_type,
		ra.rest_avg,
		ROW_NUMBER() OVER (
			PARTITION BY r.rest_type
			ORDER BY ra.rest_avg DESC
		) AS rank_in_type
	FROM cafe.restaurants r
	LEFT JOIN restaurant_avg AS ra ON r.restaurant_uuid = ra.restaurant_uuid
)
SELECT
	restaurant_name,
	rest_type,
	rest_avg
FROM ranked_restaurants
WHERE rank_in_type <= 3
ORDER BY rest_type, rank_in_type;
