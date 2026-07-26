SELECT

    DATE(starttime) AS trip_date,

    COUNT(*) AS total_trips,

    SUM(
        CASE
            WHEN usertype='Subscriber'
            THEN 1
            ELSE 0
        END
    ) AS subscriber_trips,

    SUM(
        CASE
            WHEN usertype='Customer'
            THEN 1
            ELSE 0
        END
    ) AS customer_trips,

    AVG(tripduration)
        AS avg_trip_duration_sec,

    MEDIAN(tripduration)
        AS median_trip_duration_sec,

    COUNT(DISTINCT bikeid)
        AS distinct_bikes_used,

    COUNT(DISTINCT start_station_id)
        AS distinct_start_stations

FROM {{ ref('stg_citibike_trips') }}

WHERE starttime BETWEEN
'2016-07-05'
AND
'2018-06-30'

GROUP BY 1
