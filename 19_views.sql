SET search_path TO lastmileiq;
CREATE OR REPLACE VIEW vw_delivery_performance AS SELECT o.order_id,c.zone,o.status,o.order_time,o.promised_time,o.pickup_time,EXTRACT(EPOCH FROM(o.pickup_time-o.order_time))/60 pickup_minutes FROM orders o JOIN customers c ON c.customer_id=o.customer_id;
