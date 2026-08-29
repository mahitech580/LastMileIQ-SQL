SET search_path TO lastmileiq;
SELECT status,COUNT(*) orders,ROUND(AVG(EXTRACT(EPOCH FROM (pickup_time-order_time))/60),2) pickup_minutes FROM orders GROUP BY status;
