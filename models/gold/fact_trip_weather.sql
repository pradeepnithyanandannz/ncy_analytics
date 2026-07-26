SELECT

    t.trip_date,

    t.total_trips,

    t.subscriber_trips,

    t.customer_trips,

    t.avg_trip_duration_sec,

    w.avg_temp_k,

    w.avg_humidity,

    w.avg_wind_speed,

    w.avg_cloud_pct,

    w.dominant_weather_main

FROM {{ ref('int_daily_trip_metrics') }} t

LEFT JOIN
{{ ref('int_daily_weather_metrics') }} w
ON t.trip_date=w.weather_date