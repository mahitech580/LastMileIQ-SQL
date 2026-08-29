SET search_path TO lastmileiq;
CREATE INDEX IF NOT EXISTS idx_orders_customer_time ON orders(customer_id,order_time);
CREATE INDEX IF NOT EXISTS idx_orders_status_time ON orders(status,order_time);
CREATE INDEX IF NOT EXISTS idx_assignments_courier ON courier_assignments(courier_id);
CREATE INDEX IF NOT EXISTS idx_routes_traffic ON routes(traffic_level);
