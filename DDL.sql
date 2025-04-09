DROP SCHEMA IF EXISTS cafe CASCADE; 
CREATE SCHEMA IF NOT EXISTS cafe;

DROP TYPE IF EXISTS cafe.restaurant_type;
CREATE TYPE cafe.restaurant_type AS ENUM ('coffee_shop', 'restaurant', 'bar', 'pizzeria');

DROP TABLE IF EXISTS cafe.restaurants CASCADE;
CREATE TABLE cafe.restaurants
(
      restaurant_uuid uuid                 NOT NULL DEFAULT gen_random_uuid() 
	, name            text                 NOT NULL CONSTRAINT ux_cafe_restaurants_name UNIQUE
	, restaurant_type cafe.restaurant_type NOT NULL
	, menu            jsonb                NOT NULL
	, CONSTRAINT pk_cafe_restaurants PRIMARY KEY (restaurant_uuid)
);

DROP TABLE IF EXISTS cafe.managers;
CREATE TABLE cafe.managers
(
  	  manager_uuid uuid                 NOT NULL DEFAULT gen_random_uuid()
	, name         text                 NOT NULL
	, phone        text                 NOT NULL
	, CONSTRAINT pk_cafe_managers PRIMARY KEY (manager_uuid)
);

DROP TABLE IF EXISTS cafe.restaurant_manager_work_dates;
CREATE TABLE cafe.restaurant_manager_work_dates
(
      restaurant_uuid uuid NOT NULL REFERENCES cafe.restaurants
	, manager_uuid    uuid NOT NULL REFERENCES cafe.managers
	, hired_from      date     NULL
	, hired_till      date     NULL
	, CONSTRAINT pk_cafe_restaurant_manager_work_dates PRIMARY KEY (restaurant_uuid, manager_uuid)
);

DROP TABLE IF EXISTS cafe.sales;
CREATE TABLE cafe.sales
(
	  date             date          NOT NULL
	, restaurant_uuid  uuid          NOT NULL
	, avg_check        numeric(6, 2) NOT NULL
	, CONSTRAINT pk_cafe_sales PRIMARY KEY (date, restaurant_uuid)	
);
