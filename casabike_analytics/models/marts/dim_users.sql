



WITH resume_user_trip as (
    SELECT 
        user_id , 
        COUNT(*) as nb_trips ,
        SUM(price_mad) as total_spent_mad
    FROM {{ref('stg_raw__trips')}}
    GROUP BY user_id
    ORDER BY user_id
)


SELECT 
    u.* , 
    r.nb_trips , 
    r.total_spent_mad , 
    CASE 
        WHEN r.user_id IS NULL
        THEN FALSE

        ELSE TRUE
    END as had_a_trip

FROM {{ref('stg_raw__users')}} u LEFT JOIN resume_user_trip r
        ON u.user_id = r.user_id


