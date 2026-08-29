SET search_path TO lastmileiq;
SELECT o.order_id,o.delivery_fee,dc.courier_earning,dc.fuel_cost+dc.toll_cost+dc.other_cost total_cost,ROUND(o.delivery_fee-dc.courier_earning-dc.fuel_cost-dc.toll_cost-dc.other_cost,2) contribution FROM orders o JOIN delivery_costs dc ON dc.order_id=o.order_id;
