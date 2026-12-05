
with source as (

    select * from {{ source('raw', 'users') }}

),

casted as (

    select
        user_id::INT as user_id,
        email,
        first_name,
        last_name,
        city,
        subscription_type,
        {{safe_cast_date('signup_date')}}::DATE as signup_date,
        {{safe_cast_date('updated_at')}}::DATE as updated_at

    from source

) , 

cleaned as (
    select
        user_id,
        LOWER(TRIM(email)) as email,
        INITCAP(TRIM(first_name)) as first_name,
        INITCAP(TRIM(last_name)) as last_name,
        INITCAP(TRIM(city)) as city ,
        LOWER(TRIM(subscription_type)) as subscription_type,
        signup_date ,
        updated_at

    from casted
)


select *
from cleaned

