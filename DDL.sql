/*Добавьте в этот файл все запросы, для создания схемы сafe и
 таблиц в ней в нужном порядке*/
CREATE SCHEMA IF NOT EXISTS cafe;

-- Шаг 1. Создание перечисления (ENUM) для типов заведений
CREATE TYPE cafe.restaurant_type AS ENUM ('coffee_shop', 'restaurant', 'bar', 'pizzeria');

-- Шаг 2. Создание таблицы ресторанов
CREATE TABLE cafe.restaurants (
    restaurant_uuid UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    cafe_name VARCHAR NOT NULL,
    type cafe.restaurant_type NOT NULL,
    menu JSONB
);

-- Шаг 3. Создание таблицы менеджеров
CREATE TABLE cafe.managers (
    manager_uuid UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    manager VARCHAR NOT NULL,
    manager_phone VARCHAR NOT NULL
);

-- Шаг 4. Создание таблицы период работы менеджеров
CREATE TABLE cafe.restaurant_manager_work_dates (
    restaurant_uuid UUID REFERENCES cafe.restaurants(restaurant_uuid),
    manager_uuid UUID REFERENCES cafe.managers(manager_uuid),
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    PRIMARY KEY (restaurant_uuid, manager_uuid)
);

-- Шаг 5. Создание таблицы продаж
CREATE TABLE cafe.sales (
    date DATE NOT NULL,
    restaurant_uuid UUID REFERENCES cafe.restaurants(restaurant_uuid),
    avg_check NUMERIC(6, 2) NOT NULL,
    PRIMARY KEY (date, restaurant_uuid)
);
