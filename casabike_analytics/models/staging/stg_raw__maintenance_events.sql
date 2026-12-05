

with source as (

    select * from {{ source('raw', 'maintenance_events') }}

),

casted as (

    select
        event_id::INT,
        bike_id::INT,
        event_type,
        {{safe_cast_date_time('reported_at')}}::TIMESTAMP as reported_at,
        {{safe_cast_date_time('resolved_at')}}::TIMESTAMP as resolved_at,
        cost_mad::NUMERIC(10 , 2)

    from source

) , 

cleaned as (
    select 
        event_id , 
        bike_id ,
        NULLIF(LOWER(TRIM(event_type)) , '') as event_type , 
        reported_at , 
        resolved_at , 
        cost_mad
    from casted
)

select *
from cleaned

