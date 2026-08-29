SET search_path TO lastmileiq;
SELECT courier_id,order_id,assigned_at,LAG(assigned_at) OVER(PARTITION BY courier_id ORDER BY assigned_at) previous_assignment,ROW_NUMBER() OVER(PARTITION BY courier_id ORDER BY assigned_at) sequence_no FROM courier_assignments;
