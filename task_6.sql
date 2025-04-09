/*добавьте сюда запросы для решения задания 6*/
--Задание 6
--цены на капучино на +20%.
BEGIN;
	SELECT *
	FROM cafe.restaurants r
	WHERE menu->'Кофе'->'Капучино' IS NOT NULL
	FOR UPDATE;--меню не является ключевым полем, поэтому блокируем всю строку. В идеале бы залочить через LOCK, тк надо исключить заказ капуччино по старой цене. Но это избыточная сложность, да и блокируется вся таблица.
		
	WITH price AS (
		SELECT restaurant_uuid, ((menu->'Кофе'->'Капучино')::NUMERIC * 1.2) AS new_price	
		FROM  cafe.restaurants r
		WHERE menu->'Кофе'->'Капучино' IS NOT NULL
	)
	UPDATE cafe.restaurants r 
		SET menu = jsonb_set(menu, '{"Кофе", "Капучино"}', to_jsonb(new_price))
	FROM price 
	WHERE price.restaurant_uuid = r.restaurant_uuid;
COMMIT;
