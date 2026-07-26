-- ============================================================================
-- BRONZE LAYER DDL (reference only — not a dbt model, dbt does not create
-- source/landing tables; these are populated by your ingestion process,
-- e.g. Snowpipe / COPY INTO / external stage)
-- ============================================================================

USE WAREHOUSE COMPUTE_WH;
USE DATABASE NYC_BIKE_ANALYTICS;
CREATE SCHEMA IF NOT EXISTS BRONZE;
CREATE SCHEMA IF NOT EXISTS SILVER;
CREATE SCHEMA IF NOT EXISTS GOLD;

-- Already provided by you — included here for completeness
CREATE OR REPLACE TABLE BRONZE.citibike_trips (
  tripduration        NUMBER,
  starttime           TIMESTAMP,
  stoptime            TIMESTAMP,
  start_station_id    NUMBER,
  start_station_name  STRING,
  start_station_lat   FLOAT,
  start_station_lng   FLOAT,
  end_station_id      NUMBER,
  end_station_name    STRING,
  end_station_lat     FLOAT,
  end_station_lng     FLOAT,
  bikeid              NUMBER,
  usertype            STRING,
  birth_year          STRING,   -- known to contain non-numeric junk chars
  gender              STRING,   -- known to contain inconsistent/junk values
  _file_name          STRING,
  _loaded_at          TIMESTAMP DEFAULT CURRENT_TIMESTAMP()
);

-- Weather is landed as raw JSON (one row per API pull / per file).
-- VARIANT keeps the full nested payload so nothing is lost on ingest;
-- all parsing/flattening happens in the dbt staging layer (ELT, not ETL).
CREATE OR REPLACE TABLE BRONZE.weather_raw (
  raw_json    VARIANT,
  _file_name  STRING,
  _loaded_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP()
);

-- Example load pattern (adjust stage/file format to your setup):
-- COPY INTO BRONZE.weather_raw (raw_json, _file_name)
-- FROM (
--   SELECT $1, METADATA$FILENAME
--   FROM @my_stage/weather/
-- )
-- FILE_FORMAT = (TYPE = JSON STRIP_OUTER_ARRAY = TRUE);
