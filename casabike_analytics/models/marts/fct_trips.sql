

{{
    config(
        materialized= 'incremental',
        unique_key= 'trip_id' , 
        incremental_strategy= 'delete+insert'
    )
}}



SELECT *
FROM {{ref('int_trip_enriched')}}

{% if is_incremental() %}
    WHERE trip_updated_at > (SELECT MAX(trip_updated_at) FROM {{this}}) 
{% endif %}