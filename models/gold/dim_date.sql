SELECT DISTINCT

    DATE(starttime) AS date_key,

    YEAR(starttime) AS year,
    MONTH(starttime) AS month,
    DAY(starttime) AS day,
    DAYNAME(starttime) AS day_name

FROM {{ ref('stg_citibike_trips') }}