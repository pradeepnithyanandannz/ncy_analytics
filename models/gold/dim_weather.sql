SELECT DISTINCT

    weather_main,
    weather_description

FROM {{ ref('stg_weather') }}