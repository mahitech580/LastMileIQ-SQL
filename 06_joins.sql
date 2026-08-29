SET search_path TO lastmileiq;
SELECT o.order_id,c.name AS customer,cr.name AS courier,o.status,o.delivery_fee FROM orders o JOIN customers c ON c.customer_id=o.customer_id JOIN courier_assignments ca ON ca.order_id=o.order_id JOIN couriers cr ON cr.courier_id=ca.courier_id;
