{{ config(materialized='view') }}

select source_id, nullif(trim(restaurant_name), '') as restaurant_name,
       food_type, lat, lng, overall_rating, district
from {{ source('bronze', 'restaurants') }}
where source_id is not null and restaurant_name is not null
  and lat between 45.4 and 46.1 and lng between 4.5 and 5.3
