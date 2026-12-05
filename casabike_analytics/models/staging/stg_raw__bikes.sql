

with source as (

    select * from {{ source('raw', 'bikes') }}

),

casted as (

    select
        bike_id::INT as bike_id ,
        bike_type,
        {{safe_cast_date('purchase_date')}}::DATE as purchase_date ,
        status

    from source

) , 

cleaned as (
    select
        bike_id ,
        NULLIF(LOWER(TRIM(bike_type)) , '') as bike_type ,
        purchase_date ,
        TRIM(LOWER(status)) as status
    from casted
)

select *
from cleaned



