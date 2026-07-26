SELECT

    ROW_NUMBER()
    OVER(ORDER BY starttime)
    AS trip_key,

    DATE(starttime) AS date_key,

    bikeid,

    start_station_id,

    tripduration,

    usertype,

    gender

FROM {{ ref('stg_citibike_trips') }}