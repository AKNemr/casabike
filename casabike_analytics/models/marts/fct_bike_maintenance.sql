



SELECT 
    * ,
    EXTRACT(EPOCH FROM (resolved_at - reported_at)) / 3600 as repair_hours
FROM {{ref('int_maintenance_enriched')}}



