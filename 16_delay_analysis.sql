SET search_path TO lastmileiq;
SELECT order_id,EXTRACT(EPOCH FROM(COALESCE(pickup_time,order_time)-order_time))/60 pickup_delay_minutes,EXTRACT(EPOCH FROM(COALESCE(pickup_time,promised_time)-promised_time))/60 variance_from_promise FROM orders ORDER BY pickup_delay_minutes DESC LIMIT 100;
