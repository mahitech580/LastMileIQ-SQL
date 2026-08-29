SET search_path TO lastmileiq;
SELECT EXTRACT(DOW FROM order_time) weekday,EXTRACT(HOUR FROM order_time) hour,COUNT(*) orders,ROUND(AVG(EXTRACT(EPOCH FROM (pickup_time-order_time))/60),2) avg_pickup_minutes FROM orders GROUP BY 1,2 ORDER BY avg_pickup_minutes;
