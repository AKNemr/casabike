


SELECT  
    tr.trip_id ,

    tr.user_id , 
    u.email , 
    u.first_name , 
    u.last_name ,
    u.city , 
    u.subscription_type , 
    u.signup_date ,
    u.updated_at as user_updated_at,

    tr.bike_id ,
    b.bike_type , 
    b.purchase_date , 
    b.status as bike_status, 

    tr.start_station_id , 
    start_s.station_name as start_station_name , 
    start_s.district as start_station_district , 
    start_s.latitude as start_station_latitude , 
    start_s.capacity as start_station_capacity , 
    start_s.status as start_station_status, 
    start_s.installed_at as start_installed_at,

    tr.end_station_id,
    end_s.station_name as end_station_name , 
    end_s.district as end_station_district , 
    end_s.latitude as end_station_latitude , 
    end_s.capacity as end_station_capacity , 
    end_s.status as end_station_status , 
    end_s.installed_at as end_installed_at ,

    tr.start_date_time ,
    tr.end_date_time ,
    ROUND(EXTRACT(EPOCH FROM (tr.end_date_time - tr.start_date_time)) / 60 , 2) as duration_minutes ,
    tr.distance_km , 
    tr.price_mad , 
    tr.updated_at as trip_updated_at, 
    CASE
        WHEN tr.start_date_time > tr.end_date_time
        THEN FALSE

        ELSE TRUE
    END as is_valid_duration , 
    CASE 
        WHEN u.user_id IS NULL
        THEN FALSE 

        ELSE TRUE
    END as is_known_user ,
    CASE 
        WHEN tr.end_station_id IS NULL
        THEN FALSE

        ELSE TRUE
    END as has_end_station

FROM {{ref('stg_raw__trips')}} tr LEFT JOIN {{ref('stg_raw__users')}} u
        ON tr.user_id = u.user_id
    LEFT JOIN {{ref('stg_raw__bikes')}} b
        ON tr.bike_id = b.bike_id
    LEFT JOIN {{ref('stg_raw__stations')}} start_s
        ON tr.start_station_id = start_s.station_id
    LEFT JOIN {{ref('stg_raw__stations')}} end_s
        ON tr.end_station_id = end_s.station_id
