

with source as (

    select * from {{ source('raw', 'stations') }}

),

casted as (

    select
        station_id::INT as station_id,
        station_name,
        district,
        latitude::NUMERIC(11 , 8) as latitude,
        longitude::NUMERIC(11 , 8) as logitude,
        capacity::INT,
        status,
        {{safe_cast_date('installed_at')}}::DATE as installed_at

    from source

) , 

cleaned as (
    select 
        station_id , 
        INITCAP(TRIM(station_name)) as station_name , 
        INITCAP(TRIM(district)) as district , 
        latitude , 
        capacity ,
        LOWER(TRIM(status)) as status , 
        installed_at

    from casted
)

select * 
from cleaned