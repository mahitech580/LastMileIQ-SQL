SET search_path TO lastmileiq;
SELECT c.customer_id,c.name,COUNT(o.order_id) orders,COUNT(*) FILTER(WHERE o.status='Delivered') delivered,COUNT(*) FILTER(WHERE o.status IN('Failed','Returned')) failed_or_returned FROM customers c LEFT JOIN orders o ON o.customer_id=c.customer_id GROUP BY c.customer_id,c.name ORDER BY orders DESC;
