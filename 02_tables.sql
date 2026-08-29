SET search_path TO lastmileiq;

CREATE TABLE customers (customer_id BIGSERIAL PRIMARY KEY, name TEXT NOT NULL, phone TEXT, city TEXT NOT NULL, zone TEXT NOT NULL, created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP);
CREATE TABLE couriers (courier_id BIGSERIAL PRIMARY KEY, name TEXT NOT NULL, vehicle_type TEXT NOT NULL, zone TEXT, joined_at DATE NOT NULL);
CREATE TABLE orders (order_id BIGSERIAL PRIMARY KEY, customer_id BIGINT NOT NULL, order_time TIMESTAMP NOT NULL, promised_time TIMESTAMP NOT NULL, pickup_time TIMESTAMP, status TEXT NOT NULL, delivery_fee NUMERIC(10,2) NOT NULL DEFAULT 0);
CREATE TABLE courier_assignments (assignment_id BIGSERIAL PRIMARY KEY, order_id BIGINT NOT NULL, courier_id BIGINT NOT NULL, assigned_at TIMESTAMP NOT NULL, accepted_at TIMESTAMP, unassigned_at TIMESTAMP);
CREATE TABLE routes (route_id BIGSERIAL PRIMARY KEY, courier_id BIGINT NOT NULL, route_start TIMESTAMP NOT NULL, route_end TIMESTAMP, distance_km NUMERIC(10,2), traffic_level TEXT);
CREATE TABLE route_stops (stop_id BIGSERIAL PRIMARY KEY, route_id BIGINT NOT NULL, order_id BIGINT NOT NULL, stop_sequence INT NOT NULL, arrival_time TIMESTAMP, departure_time TIMESTAMP);
CREATE TABLE delivery_attempts (attempt_id BIGSERIAL PRIMARY KEY, order_id BIGINT NOT NULL, courier_id BIGINT NOT NULL, attempted_at TIMESTAMP NOT NULL, result TEXT NOT NULL, failure_reason TEXT);
CREATE TABLE delivery_costs (cost_id BIGSERIAL PRIMARY KEY, order_id BIGINT NOT NULL, courier_id BIGINT NOT NULL, fuel_cost NUMERIC(10,2) DEFAULT 0, toll_cost NUMERIC(10,2) DEFAULT 0, other_cost NUMERIC(10,2) DEFAULT 0, courier_earning NUMERIC(10,2) DEFAULT 0);
