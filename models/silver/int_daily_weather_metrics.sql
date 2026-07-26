SELECT

    DATE(weather_timestamp)
        AS weather_date,

    AVG(temperature)
        AS avg_temp_k,

    MIN(temperature_min)
        AS min_temp_k,

    MAX(temperature_max)
        AS max_temp_k,

    AVG(humidity)
        AS avg_humidity,

    AVG(wind_speed)
        AS avg_wind_speed,

    AVG(cloud_percentage)
        AS avg_cloud_pct,

    MODE(weather_main)
        AS dominant_weather_main

FROM {{ ref('stg_weather') }}

WHERE weather_timestamp BETWEEN
'2016-07-05'
AND
'2018-06-30'

GROUP BY 1