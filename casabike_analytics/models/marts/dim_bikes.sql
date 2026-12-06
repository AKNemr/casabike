




SELECT 
    b.* , 
    s.nb_breakdown ,
    s.total_cost , 
    s.nb_non_resolved , 
    s.last_breakdown_at , 
    s.avg_repair_hours , 
    CASE 
        WHEN s.bike_id IS NULL 
        THEN FALSE 

        ELSE TRUE 
    END as had_a_panne
FROM {{ref('stg_raw__bikes')}} b LEFT JOIN {{ref('int_bike_maintenance_summary')}} s
        ON b.bike_id = s.bike_id


