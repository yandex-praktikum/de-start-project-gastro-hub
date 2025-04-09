/*добавьте сюда запросы для решения задания 6*/
--Задание 7
-- 8-800-2500-***, где
BEGIN;
	LOCK TABLE cafe.managers;

	ALTER TABLE cafe.managers ADD COLUMN phones text[2];

	WITH m AS (
		SELECT manager_uuid, ROW_NUMBER() OVER(ORDER BY name) + 99 AS rn
		FROM cafe.managers m
	)
	UPDATE cafe.managers u SET
		phones = ARRAY[concat('8-800-2500-', m.rn::text), u.phone]
	FROM m
	WHERE m.manager_uuid = u.manager_uuid;

	ALTER TABLE cafe.managers DROP COLUMN phone;
	
	--в идеале надо бы после удаления поля phone, переименовать phones в phone
	--но что-то у меня не вышло - в массив записываются ошибки, не настолько я с Posgtres знаком
COMMIT;
