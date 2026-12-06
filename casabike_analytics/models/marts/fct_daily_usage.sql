


select
    date(start_date_time)        as usage_date,
    start_station_id,
    start_station_name,
    start_station_district,

    count(*)                as nb_trips,
    sum(price_mad)          as total_revenue_mad,
    sum(distance_km)        as total_distance_km,

    avg(duration_minutes) filter (where is_valid_duration) as avg_duration_minutes,

    count(*) filter (where bike_type = 'electric')         as nb_electric_trips

from {{ ref('fct_trips') }}
group by
    date(start_date_time),
    start_station_id,
    start_station_name,
    start_station_district