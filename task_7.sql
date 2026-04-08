/*добавьте сюда запросы для решения задания 6*/
BEGIN;

-- Создаю точку сохранения что бы если что то случиться вернуться к исходным данным.
SAVEPOINT before_any_changes;

-- Блокируем таблицу managers для предотвращения изменений другими пользователями
-- Режим ACCESS EXCLUSIVE запрещает любые операции записи (INSERT, UPDATE, DELETE),
-- но оставляет возможность чтения данных (SELECT)
LOCK TABLE cafe.managers IN ACCESS EXCLUSIVE MODE;

UPDATE cafe.managers m
SET
	manager_phone = ARRAY['8-800-2500-' || LPAD((
	numbered_managers.row_num + 99)::text, 3, '0'
	), numbered_managers.old_phone]::VARCHAR
FROM (
	SELECT
	m.manager_uuid,
	m.manager_phone AS old_phone,
	ROW_NUMBER() OVER (ORDER BY m.manager_name) AS row_num
	FROM cafe.managers m
) AS numbered_managers
WHERE m.manager_uuid = numbered_managers.manager_uuid;

SELECT *
FROM cafe.managers;

-- Если на любом этапе произошла ошибка, можно откатиться к точке сохранения
-- ROLLBACK TO SAVEPOINT before_any_changes;

COMMIT;
