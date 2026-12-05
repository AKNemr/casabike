with source as (

    select * from {{ source('raw', 'trips') }}

),

casted as (

    select
        trip_id::INT as trip_id ,
        user_id::INT as user_id,
        bike_id::INT as bike_id,
        start_station_id::INT as start_station_id,
        end_station_id::INT as end_station_id,
        {{safe_cast_date_time('start_time')}}::TIMESTAMP as start_time,
        {{safe_cast_date_time('end_time')}}::TIMESTAMP as end_time,
        distance_km::NUMERIC(6 , 2) as distance_km,
        price_mad::NUMERIC(10 , 2) as price_mad,
        {{safe_cast_date_time('updated_at')}}::TIMESTAMP as updated_at

    from source

) , 

cleaned as (
    select
        trip_id ,
        user_id , 
        bike_id , 
        start_station_id , 
        end_station_id ,  
        start_time as  start_date_time, 
        end_time as end_date_time, 
        distance_km,
        price_mad,
        updated_at

    from casted
) , 

deduplicated as (
    select 
        * ,
        ROW_NUMBER() OVER(PARTITION BY trip_id ORDER BY updated_at DESC) as rn

    from cleaned
)



select 
    trip_id ,
    user_id , 
    bike_id , 
    start_station_id , 
    end_station_id ,
    start_date_time,
    end_date_time,
    distance_km,
    price_mad,
    updated_at
from deduplicated
WHERE rn = 1


