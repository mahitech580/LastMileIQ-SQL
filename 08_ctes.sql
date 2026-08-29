SET search_path TO lastmileiq;
WITH zone_orders AS (SELECT c.zone,COUNT(*) orders FROM customers c JOIN orders o ON o.customer_id=c.customer_id GROUP BY c.zone), ranked AS (SELECT *,RANK() OVER(ORDER BY orders DESC) rnk FROM zone_orders) SELECT * FROM ranked;
