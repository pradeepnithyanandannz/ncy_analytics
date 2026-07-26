SELECT DISTINCT

    start_station_id AS station_id,
    start_station_name,
    start_station_lat,
    start_station_lng

FROM {{ ref('stg_citibike_trips') }}
