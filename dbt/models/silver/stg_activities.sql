{{ config(materialized='view') }}

select activity_key, activity_name, speed_kmh, met_value, intensity
from {{ source('bronze', 'activities') }}
where activity_key is not null and activity_name is not null
  and speed_kmh > 0 and met_value > 0
