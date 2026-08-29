SET search_path TO lastmileiq;
CREATE OR REPLACE FUNCTION delivery_contribution(p_order BIGINT) RETURNS NUMERIC LANGUAGE SQL AS $$ SELECT ROUND(o.delivery_fee-dc.courier_earning-dc.fuel_cost-dc.toll_cost-dc.other_cost,2) FROM orders o JOIN delivery_costs dc ON dc.order_id=o.order_id WHERE o.order_id=p_order LIMIT 1 $$;
