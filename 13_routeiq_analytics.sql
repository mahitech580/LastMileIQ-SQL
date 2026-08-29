SET search_path TO lastmileiq;
SELECT traffic_level,COUNT(*) routes,ROUND(AVG(distance_km),2) avg_km,ROUND(AVG(EXTRACT(EPOCH FROM(route_end-route_start))/60),2) avg_minutes FROM routes GROUP BY traffic_level ORDER BY avg_minutes DESC;
