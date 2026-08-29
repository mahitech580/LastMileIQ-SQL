SET search_path TO lastmileiq;
-- Top courier in every zone by completed orders
WITH x AS (SELECT cr.courier_id,cr.name,c.zone,COUNT(*) delivered FROM couriers cr JOIN courier_assignments ca ON ca.courier_id=cr.courier_id JOIN orders o ON o.order_id=ca.order_id AND o.status='Delivered' JOIN customers c ON c.customer_id=o.customer_id GROUP BY cr.courier_id,cr.name,c.zone),r AS (SELECT *,DENSE_RANK() OVER(PARTITION BY zone ORDER BY delivered DESC) rk FROM x) SELECT * FROM r WHERE rk<=3;
