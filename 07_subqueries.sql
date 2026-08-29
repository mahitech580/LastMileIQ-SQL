SET search_path TO lastmileiq;
SELECT customer_id,SUM(delivery_fee) AS fees FROM orders GROUP BY customer_id HAVING SUM(delivery_fee)>(SELECT AVG(x.total_fee) FROM (SELECT SUM(delivery_fee) total_fee FROM orders GROUP BY customer_id)x);
