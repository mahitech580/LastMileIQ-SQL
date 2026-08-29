SET search_path TO lastmileiq;
BEGIN;
UPDATE orders SET status='Delivered' WHERE order_id=1;
INSERT INTO audit_log(table_name,action) VALUES('orders','MANUAL_TRANSACTION');
COMMIT;
-- Use ROLLBACK instead of COMMIT when testing failure handling.
