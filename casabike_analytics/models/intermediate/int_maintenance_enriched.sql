




SELECT
    m.event_id , 

    m.bike_id , 
    b.bike_type , 
    b.purchase_date , 
    b.status , 

    m.event_type , 
    m.reported_at , 
    m.resolved_at , 
    m.cost_mad ,
    CASE
        WHEN m.resolved_at < m.reported_at
        THEN FALSE

        ELSE TRUE
    END as is_valid_date , 
    CASE 
        WHEN m.resolved_at IS NULL
        THEN FALSE

        ELSE TRUE 
    END as is_resolving 

FROM {{ref('stg_raw__maintenance_events')}} m LEFT JOIN {{ref('stg_raw__bikes')}} b
        ON m.bike_id = b.bike_id
    