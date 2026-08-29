SET search_path TO lastmileiq;
EXPLAIN ANALYZE SELECT * FROM orders WHERE customer_id=42 AND order_time >= CURRENT_TIMESTAMP-INTERVAL '30 days';
-- Compare execution plans before/after indexes in 24_indexes.sql.
