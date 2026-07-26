WITH source AS (

    SELECT
        TO_TIMESTAMP(DATA:time) AS weather_timestamp,
        DATA:main.temp::FLOAT AS temperature,
        DATA:main.temp_min::FLOAT AS temperature_min,
        DATA:main.temp_max::FLOAT AS temperature_max,
        DATA:main.humidity::NUMBER AS humidity,
        DATA:wind.speed::FLOAT AS wind_speed,
        DATA:clouds.all::NUMBER AS cloud_percentage,
        DATA:weather[0].main::STRING AS weather_main,
        DATA:weather[0].description::STRING AS weather_description,
        DATA:city.name::STRING AS city,
        DATA:city.coord.lat::FLOAT AS latitude,
        DATA:city.coord.lon::FLOAT AS longitude
    FROM {{ source('bronze', 'weather_raw') }}

)

SELECT *
FROM source
WHERE weather_timestamp >= '2016-07-05'
  AND weather_timestamp < '2018-07-01'