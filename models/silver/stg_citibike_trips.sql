WITH source AS (

    SELECT *
    FROM {{ source('bronze','citibike_trips') }}

)

SELECT

    tripduration,

    starttime,

    stoptime,

    start_station_id,
    start_station_name,
    start_station_lat,
    start_station_lng,

    end_station_id,
    end_station_name,
    end_station_lat,
    end_station_lng,

    bikeid,

    CASE
        WHEN usertype IN ('Subscriber','Customer')
        THEN usertype
        ELSE 'Unknown'
    END AS usertype,


    CASE
        WHEN TRY_TO_NUMBER(birth_year)
             BETWEEN 1900 AND YEAR(CURRENT_DATE())
        THEN TRY_TO_NUMBER(birth_year)
        ELSE NULL
    END AS birth_year,


    CASE
        WHEN gender IN ('1','Male')
        THEN 'Male'

        WHEN gender IN ('2','Female')
        THEN 'Female'

        ELSE 'Unknown'
    END AS gender,


    _file_name,

    _loaded_at


FROM source


WHERE starttime >= '2016-07-05'
AND starttime < '2018-07-01'


AND tripduration > 0

AND starttime IS NOT NULL
AND stoptime IS NOT NULL