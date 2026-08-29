SET search_path TO lastmileiq;
SELECT COUNT(*) AS orders, COUNT(*) FILTER (WHERE status='Delivered') AS delivered, ROUND(AVG(delivery_fee),2) AS avg_fee FROM orders;
SELECT status, COUNT(*) FROM orders GROUP BY status ORDER BY COUNT(*) DESC;
SELECT city, COUNT(*) FROM customers GROUP BY city ORDER BY COUNT(*) DESC;
