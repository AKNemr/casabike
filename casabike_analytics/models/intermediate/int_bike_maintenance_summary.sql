

SELECT 
    bike_id , 
    COUNT(bike_id) as nb_breakdown , 
    SUM(cost_mad) as total_cost ,
    COUNT(*) FILTER (WHERE resolved_at IS NULL) as nb_non_resolved , 
    MAX(reported_at) as last_breakdown_at , 
    ROUND( (AVG(EXTRACT(EPOCH FROM (resolved_at - reported_at))) / 3600) , 2) as avg_repair_hours
    
   
FROM {{ref('stg_raw__maintenance_events')}}
GROUP BY bike_id
ORDER BY bike_id